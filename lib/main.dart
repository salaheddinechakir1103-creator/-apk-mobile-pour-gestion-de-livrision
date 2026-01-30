import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:glow/screens/splash_screen.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/providers/language_provider.dart';

void main() {
  runApp(LanguageScope(notifier: LanguageProvider(), child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  static MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>();

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    setState(() {
      _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = LanguageScope.of(context);
    return MaterialApp(
      title: 'Glow Express',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      locale: languageProvider.locale,
      supportedLocales: LanguageProvider.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;
        return Stack(
          children: [
            if (!isDark)
              Positioned.fill(
                child: Image.asset(
                  'assets/images/light_bg.jpeg',
                  fit: BoxFit.cover,
                ),
              ),
            if (child != null) child,
          ],
        );
      },
      home: const SplashScreen(),
    );
  }
}
