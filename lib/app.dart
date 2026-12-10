
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/splash_screen_page.dart';

class QuickBiteApp extends StatelessWidget {
  const QuickBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuickBite',
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}
