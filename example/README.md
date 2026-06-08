# ai_localizations Example

[中文版](./README.zh-CN.md)

A self-contained demo app with **pre-built zh / en / ja / ko translations**. Run with `flutter run` — **no `.env` or AI API key required**.

## Layout

```
example/
├── assets/translations/
│   ├── translations.json      # primary locale source (zh)
│   ├── app_zh.arb
│   ├── app_en.arb             # pre-translated
│   ├── app_ja.arb
│   └── app_ko.arb
├── custom/translations/
│   └── diff.json              # AI translation cache (pre-filled)
├── lib/
│   ├── main.dart              # demo app with locale switcher
│   └── l10n/                  # typed string accessors
└── config.yaml                # toolchain config (for regeneration)
```

## Run

```bash
cd packages/ai_localizations/example
flutter pub get
flutter run
```

Tap language chips in the app to switch between zh / en / ja / ko.

## Regenerate (optional)

To try the full toolchain, copy `config.yaml`, `.env`, and `ailoc.sh` into this example directory and run `./ailoc.sh`. ARB files are already complete — AI is usually unnecessary.

See [../README.md](../README.md) for the full integration guide.
