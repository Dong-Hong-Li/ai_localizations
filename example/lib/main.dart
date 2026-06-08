import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'extension/localizations_extension.dart';
import 'l10n/app_localizations.dart';
import 'l10n/strings/app_strings.dart';

void main() {
  runApp(const ExampleApp());
}

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  Locale _locale = const Locale('zh');

  void _setLocale(Locale locale) {
    if (_locale == locale) return;
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ai_localizations example',
      locale: _locale,
      localizationsDelegates: [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales(),
      home: HomePage(onLocaleChanged: _setLocale),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onLocaleChanged});

  final ValueChanged<Locale> onLocaleChanged;

  static const _locales = [
    (Locale('zh'), 'appstrings_langZh'),
    (Locale('en'), 'appstrings_langEn'),
    (Locale('ja'), 'appstrings_langJa'),
    (Locale('ko'), 'appstrings_langKo'),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n.app;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(l10n.welcome, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text(l10n.demoDesc, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 32),
          Text(
            l10n.switchLocale,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (locale, _) in _locales)
                ChoiceChip(
                  label: Text(_localeLabel(l10n, locale)),
                  selected: Localizations.localeOf(context) == locale,
                  onSelected: (_) => onLocaleChanged(locale),
                ),
            ],
          ),
          const SizedBox(height: 32),
          _InfoTile(label: l10n.home, value: l10n.home),
          _InfoTile(label: l10n.setting, value: l10n.setting),
          _InfoTile(label: l10n.language, value: l10n.language),
        ],
      ),
    );
  }

  String _localeLabel(AppStrings l10n, Locale locale) {
    return switch (locale.languageCode) {
      'zh' => l10n.langZh,
      'en' => l10n.langEn,
      'ja' => l10n.langJa,
      'ko' => l10n.langKo,
      _ => locale.languageCode,
    };
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(value, style: Theme.of(context).textTheme.titleSmall),
          ),
        ],
      ),
    );
  }
}
