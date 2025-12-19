import 'package:flutter/material.dart';

import '../../utils/constants/app_colors.dart';

ThemeData themeData = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  primaryColor: AppColors.primaryColor,
  colorScheme: ColorScheme.fromSwatch().copyWith(
    primary: AppColors.primaryColor,
    secondary: AppColors.secondary,
    outline: AppColors.primaryColor,

  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.background,
    centerTitle: true,
  ),
);
