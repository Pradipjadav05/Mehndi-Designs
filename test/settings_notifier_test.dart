import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:mehndi_designs/features/settings/presentation/providers/settings_provider.dart';
import 'package:mehndi_designs/services/local_storage_service.dart';
import 'package:mehndi_designs/services/service_providers.dart';

class FakeLocalStorageService extends LocalStorageService {
  FakeLocalStorageService(this.box);
  final Box<String> box;

  @override
  Box<String> stringBox(String name) => box;
}

class FakeBox implements Box<String> {
  final Map<dynamic, String> _data = {};

  @override
  String? get(dynamic key, {String? defaultValue}) => _data[key] ?? defaultValue;

  @override
  Future<void> put(dynamic key, String value) async {
    _data[key] = value;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('SettingsNotifier Unit Tests', () {
    late FakeBox fakeBox;
    late ProviderContainer container;

    setUp(() {
      fakeBox = FakeBox();
      container = ProviderContainer(
        overrides: [
          localStorageServiceProvider.overrideWithValue(
            FakeLocalStorageService(fakeBox),
          ),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state loads defaults from empty box', () {
      final settings = container.read(settingsProvider);
      expect(settings.themeMode, ThemeMode.system);
      expect(settings.languageCode, 'en');
    });

    test('initial state loads values from populated box', () {
      fakeBox._data['theme_mode'] = 'dark';
      fakeBox._data['language_code'] = 'hi';

      final newContainer = ProviderContainer(
        overrides: [
          localStorageServiceProvider.overrideWithValue(
            FakeLocalStorageService(fakeBox),
          ),
        ],
      );
      addTearDown(newContainer.dispose);

      final settings = newContainer.read(settingsProvider);
      expect(settings.themeMode, ThemeMode.dark);
      expect(settings.languageCode, 'hi');
    });

    test('updateThemeMode updates state and puts value to Box', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.updateThemeMode(ThemeMode.light);

      final settings = container.read(settingsProvider);
      expect(settings.themeMode, ThemeMode.light);
      expect(fakeBox._data['theme_mode'], 'light');
    });

    test('updateLanguageCode updates state and puts value to Box', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.updateLanguageCode('hi');

      final settings = container.read(settingsProvider);
      expect(settings.languageCode, 'hi');
      expect(fakeBox._data['language_code'], 'hi');
    });
  });
}
