import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:ion_network_mobile/core/domain/failures/failure.dart';
import 'package:ion_network_mobile/features/splash/data/datasources/splash_remote_datasource.dart';
import 'package:ion_network_mobile/features/splash/domain/entities/app_info.dart';
import 'package:ion_network_mobile/features/splash/domain/repositories/splash_repository.dart';

/// Implementasi SplashRepository, menangani error dan mengkonversi model ke entity
@LazySingleton(as: SplashRepository)
class SplashRepositoryImpl implements SplashRepository {
  SplashRepositoryImpl(this._remoteDataSource);

  final SplashRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, AppInfo>> fetchAppInfo() async {
    try {
      final model = await _remoteDataSource.fetchAppInfo();
      return Right(model.toEntity());
    } on DioException catch (e) {
      return Left(
        Failure.serverFailure(
          message: e.message ?? 'Terjadi kesalahan pada server',
        ),
      );
    } catch (_) {
      return const Left(
        Failure.unexpectedFailure(message: 'Terjadi kesalahan yang tidak terduga'),
      );
    }
  }
}
