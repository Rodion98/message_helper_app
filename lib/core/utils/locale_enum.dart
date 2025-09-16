import 'dart:ui';

enum AppLocaleEnum {
  en(Locale('en'), 'English'),
  ru(Locale('ru'), 'Русский');

  final Locale localeStr;
  final String label;

  const AppLocaleEnum(this.localeStr, this.label);

  static AppLocaleEnum fromLocale(Locale locale) {
    return AppLocaleEnum.values.firstWhere(
      (e) => e.localeStr == locale,
      orElse: () => AppLocaleEnum.en,
    );
  }
}
