import 'package:dartz/dartz.dart';
import 'package:ion_network_mobile/core/domain/failures/failure.dart';
import 'package:ion_network_mobile/features/splash/domain/entities/app_info.dart';

/// Interface repository untuk splash feature
abstract class SplashRepository {
  Future<Either<Failure, AppInfo>> fetchAppInfo();
}
