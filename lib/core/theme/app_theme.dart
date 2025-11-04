import 'package:flutter/material.dart';
import 'package:risha/core/theme/app_color.dart';

class AppTheme {
  static final darkThemeMode = ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: AppColor.backgroundColor,
      progressIndicatorTheme:
          const ProgressIndicatorThemeData(color: AppColor.primaryColor),
      appBarTheme: const AppBarTheme(backgroundColor: AppColor.primaryColor));
}
