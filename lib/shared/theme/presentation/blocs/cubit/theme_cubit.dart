import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ion_network_mobile/shared/theme/data/repositories/theme_repository.dart';

part 'theme_state.dart';

/// Cubit untuk mengelola tema aplikasi (light / dark / system)
@injectable
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit(this._repository)
      : super(ThemeState(themeMode: _repository.load()));

  final ThemeRepository _repository;

  void setThemeMode(ThemeMode mode) {
    _repository.save(mode);
    emit(ThemeState(themeMode: mode));
  }

  void toggleTheme() {
    final next = switch (state.themeMode) {
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
      ThemeMode.system => ThemeMode.light,
    };
    setThemeMode(next);
  }
}
