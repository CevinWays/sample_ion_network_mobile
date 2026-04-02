import 'package:dartz/dartz.dart';
import 'package:ion_network_mobile/core/domain/failures/failure.dart';

/// UseCase dengan parameter
abstract class UseCase<Output, Params> {
  const UseCase();
  Future<Either<Failure, Output>> call(Params params);
}

/// UseCase tanpa parameter
abstract class NoParamsUseCase<Output> {
  const NoParamsUseCase();
  Future<Either<Failure, Output>> call();
}

/// UseCase synchronous dengan parameter
abstract class SyncUseCase<Output, Params> {
  const SyncUseCase();
  Either<Failure, Output> call(Params params);
}

/// UseCase synchronous tanpa parameter
abstract class NoParamsSyncUseCase<Output> {
  const NoParamsSyncUseCase();
  Either<Failure, Output> call();
}

/// Kelas parameter kosong untuk UseCase yang tidak butuh parameter
class NoParams {
  const NoParams();
}
