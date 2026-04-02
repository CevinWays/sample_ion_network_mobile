part of 'splash_bloc.dart';

sealed class SplashEvent {
  const SplashEvent();
}

/// Event yang di-dispatch saat splash screen pertama kali tampil
class SplashStarted extends SplashEvent {
  const SplashStarted();
}
