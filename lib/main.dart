import 'package:flutter/material.dart';
import 'package:islami/splash/splash_screen.dart';
import 'package:islami/theme/theme_manager.dart';

void main() {
  runApp(const MyApplication());
}

class MyApplication extends StatelessWidget {
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.themeData,
      home: SplashScreen(),
    );
  }
}
