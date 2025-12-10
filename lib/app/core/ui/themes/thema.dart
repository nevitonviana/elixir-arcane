import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppThema {
  static ThemeData get theme => ThemeData(
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.primaryColor),
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.primaryColor,
    useMaterial3: true,
  );
}
