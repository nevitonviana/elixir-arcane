import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class Thema {
  static get theme => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.primaryColor),
    primaryColor: AppColors.primaryColor,
  );
}
