import 'strings_mixin.dart';

class AppStrings with MixinStrings {
  String get appTitle =>
      intlMessage('ai_localizations 示例', sid: 'appstrings_appTitle');

  String get welcome => intlMessage('欢迎使用国际化示例', sid: 'appstrings_welcome');

  String get home => intlMessage('首页', sid: 'appstrings_home');

  String get setting => intlMessage('设置', sid: 'appstrings_setting');

  String get language => intlMessage('语言', sid: 'appstrings_language');

  String get demoDesc => intlMessage(
    '本示例已预置 zh-Hans-CN / zh-Hant-HK / en-US / ja / ko 翻译，无需配置 AI Key 即可运行。',
    sid: 'appstrings_demoDesc',
  );

  String get switchLocale =>
      intlMessage('切换语言', sid: 'appstrings_switchLocale');

  String get langZhHansCN =>
      intlMessage('简体中文', sid: 'appstrings_langZhHansCN');

  String get langZhHantHK =>
      intlMessage('繁體中文（香港）', sid: 'appstrings_langZhHantHK');

  String get langEn => intlMessage('English', sid: 'appstrings_langEn');

  String get langJa => intlMessage('日本語', sid: 'appstrings_langJa');

  String get langKo => intlMessage('한국어', sid: 'appstrings_langKo');
}
