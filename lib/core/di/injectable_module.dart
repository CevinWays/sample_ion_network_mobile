import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:ion_network_mobile/core/config/app_config.dart';
import 'package:ion_network_mobile/core/local/hive/hive_storage.dart';
import 'package:ion_network_mobile/core/network/interceptors/auth_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  /// Dio singleton dengan base URL dari env, auth interceptor,
  /// dan logging (hanya aktif jika ENABLE_LOGGING=true).
  @lazySingleton
  Dio dio(AppConfig config, HiveStorage hiveStorage) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      AuthInterceptor(hiveStorage, baseUrl: config.baseUrl),
    );

    if (config.enableLogging) {
      dio.interceptors.add(
        LogInterceptor(
          logPrint: (obj) => log(obj.toString(), name: 'Dio'),
          requestBody: true,
          responseBody: true,
        ),
      );
    }

    return dio;
  }

  /// SharedPreferences singleton
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}
