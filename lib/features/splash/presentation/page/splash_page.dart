import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ion_network_mobile/core/extensions/context_extensions.dart';
import 'package:ion_network_mobile/core/utils/constants.dart';
import 'package:ion_network_mobile/features/splash/presentation/blocs/splash_bloc.dart';
import 'package:ion_network_mobile/injector.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SplashBloc>()..add(const SplashStarted()),
      child: const _SplashView(),
    );
  }
}

class _SplashView extends StatefulWidget {
  const _SplashView();

  @override
  State<_SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<_SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = context.colorScheme.primary;
    final onPrimary = context.colorScheme.onPrimary;

    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        switch (state) {
          case SplashSuccess():
            context.go('/');
          case SplashFailure():
            context.showSnackbar(
              message: state.message,
              type: MessageType.danger,
            );
            Future.delayed(const Duration(seconds: 2), () {
              if (context.mounted) context.go('/');
            });
          case SplashInitial():
          case SplashLoading():
            break;
        }
      },
      child: Scaffold(
        backgroundColor: primaryColor,
        body: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: onPrimary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Icon(
                      Icons.wifi_tethering,
                      size: 64,
                      color: onPrimary,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'ION Network',
                    style: context.textTheme.headlineMedium?.copyWith(
                      color: onPrimary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Connecting You, Always',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: onPrimary.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 64),
                  BlocBuilder<SplashBloc, SplashState>(
                    builder: (context, state) {
                      return switch (state) {
                        SplashLoading() => CircularProgressIndicator(
                            valueColor:
                                AlwaysStoppedAnimation<Color>(onPrimary),
                            strokeWidth: 2,
                          ),
                        _ => const SizedBox.shrink(),
                      };
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
