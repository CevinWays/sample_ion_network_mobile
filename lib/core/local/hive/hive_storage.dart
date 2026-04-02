import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

/// Nama box Hive yang tersedia.
///
/// Pisahkan data berdasarkan kategori agar clear/dispose bisa granular.
/// Tambahkan box baru di sini dan di [HiveBoxes.all] jika diperlukan.
abstract final class HiveBoxes {
  /// Data sesi (token, refresh token, user id, dll.)
  static const String session = 'session';

  /// Preferensi user (bahasa, notifikasi, dll.)
  static const String settings = 'settings';

  /// Cache sementara yang boleh dihapus kapan saja
  static const String cache = 'cache';

  static const List<String> all = [session, settings, cache];
}

/// Wrapper Hive untuk key-value storage yang cepat.
///
/// Gunakan untuk data yang butuh akses cepat dan non-relasional:
/// session token, preferensi user, lightweight cache, dsb.
///
/// Inisialisasi [init] harus dipanggil di `bootstrap.dart` sebelum DI.
///
/// Contoh penggunaan:
/// ```dart
/// // Simpan token
/// hiveStorage.putSession('access_token', 'eyJhbGci...');
///
/// // Baca token
/// final token = hiveStorage.getSession<String>('access_token');
///
/// // Hapus semua data sesi (logout)
/// await hiveStorage.clearSession();
/// ```
@lazySingleton
class HiveStorage {
  // ---------------------------------------------------------------------------
  // Initialization
  // ---------------------------------------------------------------------------

  /// Inisialisasi Hive dan buka semua box.
  /// Panggil sekali di `bootstrap.dart` sebelum `configureDependencies`.
  static Future<void> init() async {
    await Hive.initFlutter();
    for (final name in HiveBoxes.all) {
      await Hive.openBox<dynamic>(name);
    }
  }

  // ---------------------------------------------------------------------------
  // Session box — token, auth state, dsb.
  // ---------------------------------------------------------------------------

  T? getSession<T>(String key, {T? defaultValue}) =>
      _get<T>(HiveBoxes.session, key, defaultValue: defaultValue);

  Future<void> putSession<T>(String key, T value) =>
      _put<T>(HiveBoxes.session, key, value);

  Future<void> deleteSession(String key) =>
      _delete(HiveBoxes.session, key);

  Future<int> clearSession() => _clear(HiveBoxes.session);

  // ---------------------------------------------------------------------------
  // Settings box — preferensi user
  // ---------------------------------------------------------------------------

  T? getSetting<T>(String key, {T? defaultValue}) =>
      _get<T>(HiveBoxes.settings, key, defaultValue: defaultValue);

  Future<void> putSetting<T>(String key, T value) =>
      _put<T>(HiveBoxes.settings, key, value);

  Future<void> deleteSetting(String key) =>
      _delete(HiveBoxes.settings, key);

  Future<int> clearSettings() => _clear(HiveBoxes.settings);

  // ---------------------------------------------------------------------------
  // Cache box — data sementara
  // ---------------------------------------------------------------------------

  T? getCache<T>(String key, {T? defaultValue}) =>
      _get<T>(HiveBoxes.cache, key, defaultValue: defaultValue);

  Future<void> putCache<T>(String key, T value) =>
      _put<T>(HiveBoxes.cache, key, value);

  Future<void> deleteCache(String key) =>
      _delete(HiveBoxes.cache, key);

  Future<int> clearCache() => _clear(HiveBoxes.cache);

  // ---------------------------------------------------------------------------
  // Generic access — untuk box custom atau akses dinamis
  // ---------------------------------------------------------------------------

  T? get<T>(String boxName, String key, {T? defaultValue}) =>
      _get<T>(boxName, key, defaultValue: defaultValue);

  Future<void> put<T>(String boxName, String key, T value) =>
      _put<T>(boxName, key, value);

  Future<void> delete(String boxName, String key) =>
      _delete(boxName, key);

  Future<int> clear(String boxName) => _clear(boxName);

  /// Hapus semua data di semua box.
  Future<void> clearAll() async {
    for (final name in HiveBoxes.all) {
      await _clear(name);
    }
  }

  // ---------------------------------------------------------------------------
  // Internals
  // ---------------------------------------------------------------------------

  Box<dynamic> _box(String name) => Hive.box(name);

  T? _get<T>(String boxName, String key, {T? defaultValue}) =>
      _box(boxName).get(key, defaultValue: defaultValue) as T?;

  Future<void> _put<T>(String boxName, String key, T value) =>
      _box(boxName).put(key, value);

  Future<void> _delete(String boxName, String key) =>
      _box(boxName).delete(key);

  Future<int> _clear(String boxName) => _box(boxName).clear();
}
