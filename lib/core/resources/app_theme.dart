import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/resources/colors_manager.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: ColorsManager.secondaryLight,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
        color: ColorsManager.primaryLight,
      ),
      iconTheme: IconThemeData(color: ColorsManager.primaryLight),
    ),
    colorScheme: ColorScheme.light(
      primary: ColorsManager.primaryLight,
      secondary: ColorsManager.secondaryLight,
      tertiary: ColorsManager.tertiary,
      onPrimaryContainer: Colors.white,
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        color: ColorsManager.primaryLight,
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        color: ColorsManager.primaryLight,
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: TextStyle(
        color: ColorsManager.secondaryLight,
        fontSize: 28.sp,
        fontWeight: FontWeight.w700,
      ),
      labelSmall: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: ColorsManager.primaryLight
      ),
      titleSmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: ColorsManager.tertiary
      ),
    ),
    dividerTheme: DividerThemeData(color: Colors.white, thickness: 1.h),
  );

  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: ColorsManager.secondaryDark,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
        color: ColorsManager.primaryDark,
      ),
      iconTheme: IconThemeData(color: ColorsManager.primaryDark),
    ),
    colorScheme: ColorScheme.light(
      primary: ColorsManager.primaryDark,
      secondary: ColorsManager.secondaryDark,
      tertiary: ColorsManager.tertiary,
      onPrimaryContainer: Colors.white,
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        color: ColorsManager.primaryLight,
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
        titleMedium: TextStyle(
          color: ColorsManager.primaryDark,
          fontSize: 24.sp,
          fontWeight: FontWeight.w700,
        ),
      titleLarge: TextStyle(
        color: ColorsManager.secondaryDark,
        fontSize: 28.sp,
        fontWeight: FontWeight.w700,
      ),
        labelSmall: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: ColorsManager.primaryDark
        ),
        titleSmall: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: ColorsManager.tertiary
        ),
    ),
    dividerTheme: DividerThemeData(color: Colors.white, thickness: 1.h),
  );
}
