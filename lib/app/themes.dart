import 'package:flutter/material.dart';

class Themes {
  static ThemeData themeData() {
    return ThemeData(
      colorScheme: ColorScheme.light(
        primary: const Color.fromARGB(255, 179, 214, 243),
        secondary: const Color.fromARGB(255, 76, 174, 239),
        tertiary: const Color.fromARGB(255, 59, 171, 199),
      ),
    );
  }
}
