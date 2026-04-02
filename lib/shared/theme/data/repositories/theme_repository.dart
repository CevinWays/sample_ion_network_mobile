import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:ion_network_mobile/core/local/hive/hive_storage.dart';

@lazySingleton
class ThemeRepository {
  ThemeRepository(this._hive);

  final HiveStorage _hive;

  static const _key = 'theme_mode';

  ThemeMode load() {
    final value = _hive.getSetting<String>(_key);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> save(ThemeMode mode) async {
    await _hive.putSetting(_key, mode.name);
  }
}
