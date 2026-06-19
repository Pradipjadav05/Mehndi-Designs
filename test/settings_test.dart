import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mehndi_designs/features/settings/presentation/providers/settings_provider.dart';

void main() {
  group('SettingsState Unit Tests', () {
    test('SettingsState instantiates with correct values', () {
      const state = SettingsState(
        themeMode: ThemeMode.dark,
        languageCode: 'hi',
      );

      expect(state.themeMode, ThemeMode.dark);
      expect(state.languageCode, 'hi');
    });

    test('SettingsState copyWith updates themeMode correctly', () {
      const state = SettingsState(
        themeMode: ThemeMode.light,
        languageCode: 'en',
      );

      final updatedState = state.copyWith(themeMode: ThemeMode.dark);

      expect(updatedState.themeMode, ThemeMode.dark);
      expect(updatedState.languageCode, 'en');
    });

    test('SettingsState copyWith updates languageCode correctly', () {
      const state = SettingsState(
        themeMode: ThemeMode.light,
        languageCode: 'en',
      );

      final updatedState = state.copyWith(languageCode: 'hi');

      expect(updatedState.themeMode, ThemeMode.light);
      expect(updatedState.languageCode, 'hi');
    });
  });
}
