import 'package:e_santiye/core/theme/app_theme.dart';
import 'package:e_santiye/features/view/login/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'e-Şantiye',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Aydınlık Tema
      darkTheme: AppTheme.darkTheme, // Karanlık Tema
      themeMode: ThemeMode.system, // Sistem tercihine göre otomatik geçiş
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('tr', 'TR')],
      locale: const Locale('tr', 'TR'),
      home: const LoginView(),
    );
  }
}
