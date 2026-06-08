# ai_localizations 示例项目

[English](./README.md)

可独立运行的完整示例，**已预置 zh / en / ja / ko 全部翻译**，直接 `flutter run` 即可，**无需 `.env` 或 AI API Key**。

## 目录说明

```
example/
├── assets/translations/
│   ├── translations.json      # 主语言源文案（zh）
│   ├── app_zh.arb
│   ├── app_en.arb             # 已翻译完成
│   ├── app_ja.arb
│   └── app_ko.arb
├── custom/translations/
│   └── diff.json              # AI 翻译缓存（已填充，供参考）
├── lib/
│   ├── main.dart              # 可切换语言的演示 App
│   └── l10n/                  # 类型化字符串访问
└── config.yaml                # 工具链配置（重新生成时使用）
```

## 运行

```bash
cd packages/ai_localizations/example
flutter pub get
flutter run
```

在 App 内点击语言 Chip 可切换 zh / en / ja / ko，观察文案变化。

## 重新生成翻译（可选）

若需体验完整工具链，将 `config.yaml`、`.env`、`ailoc.sh` 复制到 **本 example 目录** 后执行 `./ailoc.sh`。示例已包含完整 ARB，通常无需再次调用 AI。

完整接入说明见 [../README.zh-CN.md](../README.zh-CN.md)。
