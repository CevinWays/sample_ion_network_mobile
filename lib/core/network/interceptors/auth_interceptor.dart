import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:ion_network_mobile/core/local/hive/hive_storage.dart';

/// Key yang digunakan untuk menyimpan token di HiveStorage session box.
abstract final class AuthKeys {
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
}

/// Interceptor yang menambahkan `Authorization: Bearer <token>` header
/// pada setiap request dan menangani refresh token secara otomatis.
///
/// Flow saat menerima 401 Unauthorized:
/// 1. Cek apakah token sudah di-refresh oleh request lain (stale check).
///    Jika ya, langsung retry tanpa refresh ulang.
/// 2. Jika belum, panggil refresh endpoint dengan refresh token.
/// 3. Simpan token baru, lalu retry request yang gagal.
/// 4. Jika refresh juga gagal, hapus session (force logout).
///
/// Menggunakan [QueuedInterceptor] sehingga request yang masuk saat
/// refresh sedang berlangsung akan antri dan otomatis pakai token baru.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(
    this._hiveStorage, {
    required String baseUrl,
  }) : _tokenDio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ));

  final HiveStorage _hiveStorage;

  /// Dio terpisah khusus untuk refresh token.
  /// Tidak menggunakan AuthInterceptor agar tidak terjadi infinite loop.
  final Dio _tokenDio;

  /// Path endpoint refresh token. Sesuaikan dengan API backend.
  static const _refreshPath = '/auth/refresh';

  // ---------------------------------------------------------------------------
  // Request — inject Bearer token
  // ---------------------------------------------------------------------------

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _hiveStorage.getSession<String>(AuthKeys.accessToken);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  // ---------------------------------------------------------------------------
  // Error — handle 401 dengan refresh token
  // ---------------------------------------------------------------------------

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Bandingkan token yang dipakai di request gagal dengan token terkini.
    // Jika berbeda, berarti sudah di-refresh oleh request lain dalam antrian.
    final failedToken = err.requestOptions.headers['Authorization'] as String?;
    final currentToken = _hiveStorage.getSession<String>(AuthKeys.accessToken);

    if (_isTokenAlreadyRefreshed(failedToken, currentToken)) {
      log('Token already refreshed — retrying', name: 'AuthInterceptor');
      final response = await _retry(err.requestOptions);
      return handler.resolve(response);
    }

    // Coba refresh token
    final refreshed = await _tryRefreshToken();

    if (refreshed) {
      log('Token refreshed — retrying', name: 'AuthInterceptor');
      final response = await _retry(err.requestOptions);
      return handler.resolve(response);
    }

    // Refresh gagal — force logout
    log('Refresh failed — clearing session', name: 'AuthInterceptor');
    await _hiveStorage.clearSession();
    handler.next(err);
  }

  // ---------------------------------------------------------------------------
  // Internals
  // ---------------------------------------------------------------------------

  bool _isTokenAlreadyRefreshed(String? failedBearer, String? currentToken) {
    if (failedBearer == null || currentToken == null) return false;
    return failedBearer != 'Bearer $currentToken';
  }

  /// Memanggil refresh endpoint. Return `true` jika berhasil.
  ///
  /// Sesuaikan request body dan response mapping sesuai kontrak API backend.
  Future<bool> _tryRefreshToken() async {
    final refreshToken =
        _hiveStorage.getSession<String>(AuthKeys.refreshToken);

    if (refreshToken == null || refreshToken.isEmpty) return false;

    try {
      final response = await _tokenDio.post<Map<String, dynamic>>(
        _refreshPath,
        data: {'refresh_token': refreshToken},
      );

      final data = response.data;
      if (data == null) return false;

      final newAccessToken = data['access_token'] as String?;
      if (newAccessToken == null) return false;

      await _hiveStorage.putSession(AuthKeys.accessToken, newAccessToken);

      // Simpan refresh token baru jika backend mengirimnya (token rotation)
      final newRefreshToken = data['refresh_token'] as String?;
      if (newRefreshToken != null) {
        await _hiveStorage.putSession(AuthKeys.refreshToken, newRefreshToken);
      }

      return true;
    } on DioException catch (e) {
      log(
        'Refresh token request failed: ${e.message}',
        name: 'AuthInterceptor',
      );
      return false;
    }
  }

  /// Retry request yang gagal menggunakan token baru.
  /// Menggunakan [_tokenDio] agar tidak masuk interceptor lagi.
  Future<Response<dynamic>> _retry(RequestOptions requestOptions) {
    final token = _hiveStorage.getSession<String>(AuthKeys.accessToken);
    requestOptions.headers['Authorization'] = 'Bearer $token';
    return _tokenDio.fetch(requestOptions);
  }
}
