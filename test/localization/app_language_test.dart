import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/app/localization/app_language.dart';

void main() {
  group('AppLanguage', () {
    test('contains all supported languages and system default', () {
      expect(AppLanguage.values.length, 7);
      expect(AppLanguage.defaultLanguage, AppLanguage.english);
    });

    test('maps code, label, and locale', () {
      expect(AppLanguage.english.code, 'en');
      expect(AppLanguage.english.label, 'English');
      expect(AppLanguage.english.locale, const Locale('en'));
      
      expect(AppLanguage.system.code, 'system');
      expect(AppLanguage.system.locale, isNull);
    });

    test('fromCode resolves supported codes', () {
      expect(AppLanguage.fromCode('en'), AppLanguage.english);
      expect(AppLanguage.fromCode('es'), AppLanguage.spanish);
      expect(AppLanguage.fromCode('hi'), AppLanguage.hindi);
      expect(AppLanguage.fromCode('system'), AppLanguage.system);
      expect(AppLanguage.fromCode('unknown'), isNull);
    });

    test('fromLocaleOrFallback falls back for unsupported locales', () {
      expect(
        AppLanguage.fromLocaleOrFallback(const Locale('en')),
        AppLanguage.english,
      );
      expect(
        AppLanguage.fromLocaleOrFallback(const Locale('es')),
        AppLanguage.spanish,
      );
      expect(
        AppLanguage.fromLocaleOrFallback(const Locale('ja')),
        AppLanguage.english, // Fallback
      );
    });
  });
}
