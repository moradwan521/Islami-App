import 'package:flutter/material.dart';

abstract class ThemeManager {

  static ThemeData themeData = ThemeData(
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: false,
        selectedItemColor: Colors.white,
        selectedLabelStyle: TextStyle(color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 12
        ),
      )
  );
}