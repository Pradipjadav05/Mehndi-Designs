// ignore_for_file: deprecated_member_use

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/widgets/adaptive_content.dart';
import '../providers/settings_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider);
    final settingsNotifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text('settings.title'.tr()),
      ),
      body: SafeArea(
        child: AdaptiveContent(
          maxWidth: 720,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              // Theme settings section
              _sectionHeader(context, 'settings.theme'.tr()),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      RadioListTile<ThemeMode>(
                        title: Text('settings.theme_system'.tr()),
                        value: ThemeMode.system,
                        groupValue: settings.themeMode,
                        onChanged: (mode) {
                          if (mode != null) {
                            settingsNotifier.updateThemeMode(mode);
                          }
                        },
                      ),
                      const Divider(height: 1),
                      RadioListTile<ThemeMode>(
                        title: Text('settings.theme_light'.tr()),
                        value: ThemeMode.light,
                        groupValue: settings.themeMode,
                        onChanged: (mode) {
                          if (mode != null) {
                            settingsNotifier.updateThemeMode(mode);
                          }
                        },
                      ),
                      const Divider(height: 1),
                      RadioListTile<ThemeMode>(
                        title: Text('settings.theme_dark'.tr()),
                        value: ThemeMode.dark,
                        groupValue: settings.themeMode,
                        onChanged: (mode) {
                          if (mode != null) {
                            settingsNotifier.updateThemeMode(mode);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Language settings section
              _sectionHeader(context, 'settings.language'.tr()),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      filled: false,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    value: settings.languageCode,
                    items: [
                      DropdownMenuItem(
                        value: 'en',
                        child: Text('settings.lang_en'.tr()),
                      ),
                      DropdownMenuItem(
                        value: 'hi',
                        child: Text('settings.lang_hi'.tr()),
                      ),
                    ],
                    onChanged: (lang) {
                      if (lang != null) {
                        settingsNotifier.updateLanguageCode(lang);
                        context.setLocale(Locale(lang));
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Ad settings info section
              _sectionHeader(context, 'settings.ads'.tr()),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'settings.ads_desc'.tr(),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // About section
              _sectionHeader(context, 'settings.about'.tr()),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'settings.about_desc'.tr(),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Version: 1.0.0+1',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}
