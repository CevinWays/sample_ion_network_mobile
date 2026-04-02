import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ion_network_mobile/app/theme/app_colors.dart';
import 'package:ion_network_mobile/core/utils/constants.dart';
import 'package:ion_network_mobile/shared/theme/presentation/blocs/cubit/theme_cubit.dart';

extension BuildContextExtensions on BuildContext {
  /// Tampilkan SnackBar dari mana saja menggunakan rootScaffoldMessengerKey.
  /// Warna otomatis menggunakan [AppColors] dari theme aktif.
  void showSnackbar({
    required String message,
    MessageType type = MessageType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final colors = appColors;

    final (backgroundColor, icon) = switch (type) {
      MessageType.success => (colors.success, Icons.check_circle_outline),
      MessageType.warning => (colors.warning, Icons.warning_amber_outlined),
      MessageType.danger => (colors.danger, Icons.error_outline),
      MessageType.info => (colors.info, Icons.info_outline),
    };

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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
