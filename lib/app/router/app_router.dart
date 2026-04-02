import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:ion_network_mobile/features/home/presentation/pages/home_page.dart';
import 'package:ion_network_mobile/features/splash/presentation/page/splash_page.dart';

/// Kelas yang berisi nama-nama route
class AppRouter extends Equatable {
  static const String splash = 'splash';
  static const String home = 'home';

  @override
  List<Object?> get props => [splash, home];
}

/// Factory function untuk membuat GoRouter
GoRouter router([String? initialLocation]) => GoRouter(
      debugLogDiagnostics: kDebugMode || kProfileMode,
      initialLocation: initialLocation ?? '/splash',
      routes: [
        GoRoute(
          path: '/splash',
          name: AppRouter.splash,
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: '/',
          name: AppRouter.home,
          builder: (context, state) => const HomePage(),
        ),
      ],
    );
