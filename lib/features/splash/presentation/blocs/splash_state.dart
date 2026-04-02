part of 'splash_bloc.dart';

sealed class SplashState {
  const SplashState();
}

/// State awal (sebelum proses dimulai)
class SplashInitial extends SplashState {
  const SplashInitial();
}

/// State saat proses inisialisasi berjalan
class SplashLoading extends SplashState {
  const SplashLoading();
}

/// State saat berhasil mendapat data dari server
class SplashSuccess extends SplashState {
  const SplashSuccess({required this.appInfo});
  final AppInfo appInfo;
}

/// State saat terjadi error
class SplashFailure extends SplashState {
  const SplashFailure({required this.message});
  final String message;
}
