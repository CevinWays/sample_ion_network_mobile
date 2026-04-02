import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ion_network_mobile/core/domain/failures/failure.dart';
import 'package:ion_network_mobile/core/domain/usecases/usecase.dart';
import 'package:ion_network_mobile/features/splash/domain/entities/app_info.dart';
import 'package:ion_network_mobile/features/splash/domain/repositories/splash_repository.dart';

/// Use case untuk mengambil info aplikasi saat splash
@lazySingleton
class FetchAppInfoUseCase extends NoParamsUseCase<AppInfo> {
  const FetchAppInfoUseCase(this._repository);

  final SplashRepository _repository;

  @override
  Future<Either<Failure, AppInfo>> call() => _repository.fetchAppInfo();
}
