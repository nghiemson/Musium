import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/languages/en.dart';
import 'package:musium/core/languages/vi.dart';

class LocalizationService extends Translations {
  // Default locale
  static Locale locale = const Locale('vn', 'VN');

  // static final locale = Locale('en', 'EN');

  // fallbackLocale saves the day when the locale gets in trouble
  static final fallbackLocale = const Locale('vn', 'VN');

  // Supported languages
  // Needs to be same order with locales
  static final langs = [
    'VN',
    'EN',
  ];

  // Supported locales
  // Needs to be same order with langs
  static final locales = [
    const Locale('vn', 'VN'),
    const Locale('en', 'EN'),
  ];

  // Keys and their translations
  // Translations are separated maps in `lang` file
  @override
  Map<String, Map<String, String>> get keys => {
    'vn': vi,
    'en': en,
  };

  // Gets locale from language, and updates the locale
  void changeLocale(String lang) {
    final newLocale = _getLocaleFromLanguage(lang);
    Get.updateLocale(newLocale);

    locale = lang == 'VN' ? const Locale('vn', 'VN') : const Locale('en', 'EN');
  }

  // Finds language in `langs` list and returns it as Locale
  Locale _getLocaleFromLanguage(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) {
        return locales[i];
      }
    }

    return Get.locale ?? const Locale('VN');
  }
}

class UpgraderLocalizations {
  UpgraderLocalizations(this.locale);

  final Locale locale;

  static UpgraderLocalizations of(BuildContext context) {
    return Localizations.of<UpgraderLocalizations>(
      context,
      UpgraderLocalizations,
    )!;
  }

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'checking': 'Checking...',
      'title': 'Upgrader Localization Example',
    },
    'es': {
      'checking': 'Comprobando...',
      'title': 'Ejemplo Upgrader',
    },
  };

  String get checking {
    return _localizedValues[locale.languageCode]!['checking']!;
  }

  String get title {
    return _localizedValues[locale.languageCode]!['title']!;
  }
}

class UpgraderLocalizationsDelegate
    extends LocalizationsDelegate<UpgraderLocalizations> {
  const UpgraderLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => [
    'en',
    'es',
    'vi',
  ].contains(locale.languageCode);

  @override
  Future<UpgraderLocalizations> load(Locale locale) {
    return SynchronousFuture<UpgraderLocalizations>(
      UpgraderLocalizations(locale),
    );
  }

  @override
  bool shouldReload(UpgraderLocalizationsDelegate old) => false;
}
