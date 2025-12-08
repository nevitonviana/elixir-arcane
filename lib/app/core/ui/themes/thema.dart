import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppThema {
  static ThemeData get theme => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.primaryColor),
    primaryColor: AppColors.primaryColor,
  );
}
