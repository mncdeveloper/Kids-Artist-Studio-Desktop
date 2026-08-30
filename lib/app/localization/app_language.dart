import 'package:flutter/widgets.dart';

/// Supported app languages (ETS-07).
///
/// Single source of truth for what languages the app ships.
enum AppLanguage {
  system(code: 'system', label: 'System Default'),
  english(code: 'en', label: 'English'),
  spanish(code: 'es', label: 'Español'),
  french(code: 'fr', label: 'Français'),
  german(code: 'de', label: 'Deutsch'),
  hindi(code: 'hi', label: 'हिन्दी'),
  portuguese(code: 'pt', label: 'Português');

  const AppLanguage({required this.code, required this.label});

  /// BCP-47 language code (or 'system' for default).
  final String code;

  /// Human-readable native name.
  final String label;

  /// The Flutter [Locale] for this language, or null for system.
  Locale? get locale => code == 'system' ? null : Locale(code);

  /// The language the app falls back to when nothing is saved/supported.
  static AppLanguage get defaultLanguage => english;

  /// List of locales that are actually supported (excluding 'system').
  static List<Locale> get supportedLocales => values
      .where((l) => l.code != 'system')
      .map((l) => Locale(l.code))
      .toList();

  /// Resolves [code] to its [AppLanguage], or `null` when unsupported.
  static AppLanguage? fromCode(String? code) {
    for (final language in values) {
      if (language.code == code) return language;
    }
    return null;
  }

  /// Resolves [locale], falling back to [defaultLanguage] when unsupported.
  static AppLanguage fromLocaleOrFallback(Locale locale) {
    final supported = fromCode(locale.languageCode);
    return supported ?? defaultLanguage;
  }
}
