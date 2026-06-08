import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ai_localizations/ai_localizations.dart';

import 'strings/strings.dart';

class AppLocalizationsDelegate extends LocalizationsDelegate<LocalizationsSdk> {
  AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales().contains(locale);

  @override
  Future<LocalizationsSdk> load(Locale locale) {
    final lastLoaded = LocalizationsSdk.lastLoadedLocalizationsSdk;
    if (lastLoaded != null && lastLoaded.locale == locale) {
      return SynchronousFuture<LocalizationsSdk>(lastLoaded);
    }
    return LocalizationsSdk.load(locale);
  }

  @override
  bool shouldReload(LocalizationsDelegate<LocalizationsSdk> old) => false;
}

extension AppLocalizations on LocalizationsSdk {
  static List<Locale> supportedLocales() {
    return const [Locale('zh'), Locale('en'), Locale('ja'), Locale('ko')];
  }

  AppStrings get app => AppStrings();

  BaseStrings get base => BaseStrings();
}
