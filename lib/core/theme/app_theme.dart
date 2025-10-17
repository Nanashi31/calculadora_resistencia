import 'package:flutter/material.dart';
import 'package:calculadora_resistencia/core/theme/interactive_elements_theme.dart';
import 'package:calculadora_resistencia/core/theme/text_styles.dart';

const Color primaryColor = Color(0xFF1A1A1A);

final ThemeData appTheme = ThemeData(
  primaryColor: primaryColor,
  colorScheme: ColorScheme.fromSeed(seedColor: primaryColor, brightness: Brightness.dark),
  useMaterial3: true,
  scaffoldBackgroundColor: primaryColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: primaryColor,
    elevation: 0,
    titleTextStyle: resultLabelStyle,
  ),
  dropdownMenuTheme: dropdownMenuThemeData,
  textTheme: const TextTheme(
    bodyLarge: bandLabelStyle,
    labelLarge: resultLabelStyle,
  ),
);
