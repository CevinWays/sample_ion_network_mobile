import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ion_network_mobile/app/theme/app_colors.dart';
import 'package:ion_network_mobile/core/utils/constants.dart';
import 'package:ion_network_mobile/shared/theme/presentation/blocs/cubit/theme_cubit.dart';

extension BuildContextExtensions on BuildContext {
  /// Tampilkan SnackBar dari mana saja menggunakan rootScaffoldMessengerKey
  void showSnackbar({
    required String message,
    MessageType type = MessageType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    Color backgroundColor;
    IconData icon;

    switch (type) {
      case MessageType.success:
        backgroundColor = Colors.green.shade700;
        icon = Icons.check_circle_outline;
      case MessageType.warning:
        backgroundColor = Colors.orange.shade700;
        icon = Icons.warning_amber_outlined;
      case MessageType.danger:
        backgroundColor = Colors.red.shade700;
        icon = Icons.error_outline;
      case MessageType.info:
        backgroundColor = Colors.blueGrey.shade700;
        icon = Icons.info_outline;
    }

    rootScaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Shortcut untuk MediaQuery
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  double get screenWidth => mediaQuery.size.width;
  double get screenHeight => mediaQuery.size.height;

  /// Cek apakah tema aktif saat ini adalah dark mode
  bool get isDarkMode => theme.brightness == Brightness.dark;

  /// Shortcut untuk Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;

  /// Custom color tokens (success, warning, danger, text, background, dll.)
  AppColors get appColors => theme.extension<AppColors>()!;

  /// Shortcut untuk ThemeCubit
  ThemeCubit get themeCubit => read<ThemeCubit>();
}
