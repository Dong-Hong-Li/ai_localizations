# ai_localizations Example

[中文版](./README.zh-CN.md)

A self-contained demo app with **pre-built BCP-47 locale translations** (`zh-Hans-CN` / `zh-Hant-HK` / `en-US` / `ja` / `ko`). Run with `flutter run` — **no `.env` or AI API key required**.

## Layout

```
example/
├── assets/translations/
│   ├── translations.json         # primary locale source (zh-Hans-CN)
│   ├── app_zh_Hans_CN.arb
│   ├── app_zh_Hant_HK.arb        # Traditional Chinese (Hong Kong)
│   ├── app_en_US.arb
│   ├── app_ja.arb
│   └── app_ko.arb
├── lib/
│   ├── main.dart                 # demo app with locale switcher
│   └── l10n/                     # typed string accessors
└── config.yaml                   # BCP-47 locale config (for regeneration)
```

## Run

```bash
cd packages/ai_localizations/example
flutter pub get
flutter run
```

Tap language chips to switch between locales and compare Simplified / Traditional (HK) / English copy.

## Regenerate (optional)

To try the full toolchain, copy `config.yaml`, `.env`, and `ailoc.sh` into this example directory and run `./ailoc.sh`. ARB files are already complete — AI is usually unnecessary.

See [../README.md](../README.md) for the full integration guide.
