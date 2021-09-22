import 'package:flutter/material.dart';

final theme = ThemeData(
  primarySwatch: Colors.blue,
  visualDensity: VisualDensity.adaptivePlatformDensity,
  iconTheme: const IconThemeData(
    color: Colors.white,
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      textStyle: const TextStyle(fontFamily: 'PumpedUpKicks', fontWeight: FontWeight.bold),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: const TextStyle(fontFamily: 'PumpedUpKicks', fontWeight: FontWeight.bold),
      splashFactory: NoSplash.splashFactory,
    ),
  ),
);

extension CustomTheme on ThemeData {
  TextStyle get defaultTextStyle => const TextStyle(
        fontFamily: 'PumpedUpKicks',
        fontWeight: FontWeight.bold,
      );
}
