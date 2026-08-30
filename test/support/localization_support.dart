import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

/// Test wrapper that provides [AppLocalizations].
class LocalizationTestWrapper extends StatelessWidget {
  const LocalizationTestWrapper({required this.child, this.locale = const Locale('en'), super.key});

  final Widget child;
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
        Locale('fr'),
        Locale('de'),
        Locale('hi'),
        Locale('pt'),
      ],
      home: Material(child: child),
    );
  }
}
