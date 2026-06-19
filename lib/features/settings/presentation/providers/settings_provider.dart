import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../../../core/constants/storage_boxes.dart';
import '../../../../services/service_providers.dart';

class SettingsState {
  final ThemeMode themeMode;
  final String languageCode;

  const SettingsState({
    required this.themeMode,
    required this.languageCode,
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    String? languageCode,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      languageCode: languageCode ?? this.languageCode,
    );
  }
}

class SettingsNotifier extends Notifier<SettingsState> {
  late final Box<String> _box;

  static const _themeKey = 'theme_mode';
  static const _langKey = 'language_code';

  @override
  SettingsState build() {
    final storage = ref.read(localStorageServiceProvider);
    _box = storage.stringBox(StorageBoxes.settings);

    final themeStr = _box.get(_themeKey) ?? 'system';
    final langStr = _box.get(_langKey) ?? 'en';

    ThemeMode themeMode;
    switch (themeStr) {
      case 'light':
        themeMode = ThemeMode.light;
        break;
      case 'dark':
        themeMode = ThemeMode.dark;
        break;
      default:
        themeMode = ThemeMode.system;
    }

    return SettingsState(
      themeMode: themeMode,
      languageCode: langStr,
    );
  }

  Future<void> updateThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    String themeStr;
    switch (mode) {
      case ThemeMode.light:
        themeStr = 'light';
        break;
      case ThemeMode.dark:
        themeStr = 'dark';
        break;
      case ThemeMode.system:
        themeStr = 'system';
        break;
    }
    await _box.put(_themeKey, themeStr);
  }

  Future<void> updateLanguageCode(String code) async {
    state = state.copyWith(languageCode: code);
    await _box.put(_langKey, code);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, SettingsState>(() {
  return SettingsNotifier();
});
