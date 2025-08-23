import 'package:flutter/material.dart';
import 'package:news/core/dark_colors.dart';
import 'package:news/core/light_colors.dart';
import 'package:news/core/main_colors.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;

  MainColors get colors =>
      themeMode == ThemeMode.light ? LightColors() : DarkColors();

  toggleTheme() {
    if (themeMode == ThemeMode.light) {
      themeMode = ThemeMode.dark;
    } else {
      themeMode = ThemeMode.light;
    }
    notifyListeners();
  }
}
