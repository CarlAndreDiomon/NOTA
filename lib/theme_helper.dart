import 'package:flutter/material.dart';

extension ThemeContext on BuildContext {
  bool get isDarkMode {
    return MediaQuery.of(this).platformBrightness == Brightness.dark;
  }
}
