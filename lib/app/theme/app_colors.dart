import 'package:flutter/material.dart';

/// Custom color tokens yang tidak tercakup oleh [ColorScheme] bawaan.
///
/// Didaftarkan sebagai [ThemeExtension] di [ThemeData.extensions],
/// sehingga otomatis adaptif light/dark dan mendukung lerp (animasi transisi).
///
/// Akses via context extension:
/// ```dart
/// final colors = context.appColors;
/// Container(color: colors.success);
/// Text('Warning', style: TextStyle(color: colors.warning));
/// ```
///
/// Tambahkan warna custom baru di sini.
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.backgroundCard,
    required this.backgroundPage,
    required this.border,
    required this.divider,
  });

  final Color success;
  final Color warning;
  final Color danger;
  final Color info;
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;
  final Color backgroundCard;
  final Color backgroundPage;
  final Color border;
  final Color divider;

  // ---------------------------------------------------------------------------
  // Light palette
  // ---------------------------------------------------------------------------

  static const light = AppColors(
    success: Color(0xFF16A34A),
    warning: Color(0xFFF59E0B),
    danger: Color(0xFFDC2626),
    info: Color(0xFF2563EB),
    textPrimary: Color(0xFF111827),
    textSecondary: Color(0xFF6B7280),
    textDisabled: Color(0xFF9CA3AF),
    backgroundCard: Colors.white,
    backgroundPage: Color(0xFFF9FAFB),
    border: Color(0xFFE5E7EB),
    divider: Color(0xFFE5E7EB),
  );

  // ---------------------------------------------------------------------------
  // Dark palette
  // ---------------------------------------------------------------------------

  static const dark = AppColors(
    success: Color(0xFF4ADE80),
    warning: Color(0xFFFBBF24),
    danger: Color(0xFFF87171),
    info: Color(0xFF60A5FA),
    textPrimary: Color(0xFFF9FAFB),
    textSecondary: Color(0xFF9CA3AF),
    textDisabled: Color(0xFF6B7280),
    backgroundCard: Color(0xFF1F2937),
    backgroundPage: Color(0xFF111827),
    border: Color(0xFF374151),
    divider: Color(0xFF374151),
  );

  // ---------------------------------------------------------------------------
  // ThemeExtension overrides
  // ---------------------------------------------------------------------------

  @override
  AppColors copyWith({
    Color? success,
    Color? warning,
    Color? danger,
    Color? info,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? backgroundCard,
    Color? backgroundPage,
    Color? border,
    Color? divider,
  }) {
    return AppColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      info: info ?? this.info,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      backgroundCard: backgroundCard ?? this.backgroundCard,
      backgroundPage: backgroundPage ?? this.backgroundPage,
      border: border ?? this.border,
      divider: divider ?? this.divider,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      info: Color.lerp(info, other.info, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      backgroundCard: Color.lerp(backgroundCard, other.backgroundCard, t)!,
      backgroundPage: Color.lerp(backgroundPage, other.backgroundPage, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
    );
  }
}
