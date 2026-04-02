// Core domain failure classes (sealed class pattern)
// Digunakan sebagai Left pada Either<Failure, T> di use case & repository

sealed class Failure {
  const Failure();

  const factory Failure.localFailure({required String message}) = LocalFailure;
  const factory Failure.serverFailure({required String message}) =
      ServerFailure;
  const factory Failure.unauthorizedFailure({required String message}) =
      UnauthorizedFailure;
  const factory Failure.unexpectedFailure({required String message}) =
      UnexpectedFailure;
}

class LocalFailure extends Failure {
  const LocalFailure({required this.message});
  final String message;
}

class ServerFailure extends Failure {
  const ServerFailure({required this.message});
  final String message;
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({required this.message});
  final String message;
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure({required this.message});
  final String message;
}
