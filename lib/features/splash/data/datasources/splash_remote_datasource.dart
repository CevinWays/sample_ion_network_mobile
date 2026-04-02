import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:ion_network_mobile/features/splash/data/models/app_info_model.dart';

/// Remote data source untuk splash feature menggunakan Dio
abstract class SplashRemoteDataSource {
  /// Fetch informasi app dari remote server
  Future<AppInfoModel> fetchAppInfo();
}

@LazySingleton(as: SplashRemoteDataSource)
class SplashRemoteDataSourceImpl implements SplashRemoteDataSource {
  SplashRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<AppInfoModel> fetchAppInfo() async {
    // Contoh endpoint: JSONPlaceholder sebagai simulasi API server
    final response = await _dio.get<Map<String, dynamic>>(
      'https://jsonplaceholder.typicode.com/todos/1',
    );

    return AppInfoModel.fromJson(response.data!);
  }
}
