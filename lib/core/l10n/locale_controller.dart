import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final localeControllerProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale> {
  static const _localeKey = 'app_locale';
  static const _supportedLocales = {'en', 'fr', 'ar'};
  late SharedPreferences _preferences;

  @override
  Locale build() {
    _preferences = ref.read(sharedPreferencesProvider);
    final savedLocale = _preferences.getString(_localeKey);
    if (savedLocale != null && _supportedLocales.contains(savedLocale)) {
      return Locale(savedLocale);
    }
    return const Locale('en');
  }

  Future<void> setLocale(Locale locale) async {
    if (!_supportedLocales.contains(locale.languageCode)) return;
    await _preferences.setString(_localeKey, locale.languageCode);
    state = locale;
  }
}

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('SharedPreferences must be overridden.'),
);
