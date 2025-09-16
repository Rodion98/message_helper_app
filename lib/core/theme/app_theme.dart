import 'package:flutter/material.dart';
import 'package:message_helper_project/core/recources/app_colors.dart';
import 'package:message_helper_project/core/recources/app_typography.dart';
import 'package:message_helper_project/core/recources/design_colors.dart';
import 'package:message_helper_project/core/recources/dimensions.dart';
import 'package:message_helper_project/core/theme/switcher_theme.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      colorScheme: const ColorScheme.light(primary: Color(0xffD8FD53)),
      fontFamily: 'Manrope',
      scaffoldBackgroundColor: const Color(0xFF27272A),

      appBarTheme: AppComponentsTheme.appBarTheme,
      bottomNavigationBarTheme: AppComponentsTheme.bottomNavigationBarTheme,
      elevatedButtonTheme: AppComponentsTheme.elevatedButtonTheme,
      bottomSheetTheme: AppComponentsTheme.bottomSheetTheme,
      iconTheme: AppComponentsTheme.iconDataTheme,
      inputDecorationTheme: AppComponentsTheme.inputDecorationTheme,
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return const Color(0xFF636363);
        }),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.hovered)) {
            return Colors.white;
          }
          if (states.contains(WidgetState.pressed)) {
            return Colors.white;
          }
          return null;
        }),
        splashRadius: 24,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFF636363),
        space: 1,
        thickness: 1,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        unselectedLabelColor: const Color(0xffD1D5DB),
        labelColor: Color(0xffF8FAFC),
      ),
      extensions: [AppTypography.dark, DesignColors.dark, SwitcherTheme.dark],
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      extensions: [AppTypography.dark, DesignColors.light, SwitcherTheme.dark],
      brightness: Brightness.light,
      primaryColor: const Color(0xff2A2A2E),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        titleTextStyle: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.black,
          textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff2A2A2E),
          foregroundColor: Colors.white,
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xffF1F5F9),
        labelStyle: const TextStyle(color: Colors.black54),
        suffixIconColor: Colors.black54,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      iconTheme: const IconThemeData(color: Color(0xff989898)),
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE2E8F0),
        space: 1,
        thickness: 1,
      ),
      fontFamily: 'Manrope',
      colorScheme: const ColorScheme.light(primary: Color(0xff2A2A2E)),
    );
  }
}

class AppComponentsTheme {
  static AppBarTheme appBarTheme = const AppBarTheme(
    backgroundColor: Color(0xFF242428),
    elevation: 0,
    titleTextStyle: TextStyle(
      fontFamily: 'Unbounded',
      fontSize: 14,
      height: 22 / 14,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    iconTheme: IconThemeData(color: Color(0xffF8FAFC)),
  );

  static BottomNavigationBarThemeData bottomNavigationBarTheme =
      const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.greyDark,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.greyLight,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      );

  static ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xffD8FD53),
      foregroundColor: const Color(0xff242428),
      textStyle: const TextStyle(
        fontFamily: 'Manrope',
        fontSize: 14,
        height: 18 / 14,
        color: Color(0xffF8FAFC),
        fontWeight: FontWeight.w600,
      ),
      elevation: 0,
      disabledBackgroundColor: const Color(0xffD1D5DB),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.unit4),
      ),
    ),
  );

  static BottomSheetThemeData bottomSheetTheme = const BottomSheetThemeData(
    backgroundColor: AppColors.greyDark,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(Dimensions.unit2),
      ),
    ),
  );

  static IconThemeData iconDataTheme = const IconThemeData(
    color: Color(0xffF8FAFC),
  );

  static InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: AppColors.greyDark,
    labelStyle: const TextStyle(
      fontFamily: 'Manrope',
      fontSize: 13,
      height: 20 / 13,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w400,
    ),
    suffixIconColor: AppColors.greyLight,
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white24),
      borderRadius: BorderRadius.circular(Dimensions.unit2),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white24),
      borderRadius: BorderRadius.circular(Dimensions.unit2),
    ),
    border: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white24),
      borderRadius: BorderRadius.circular(Dimensions.unit2),
    ),
  );
}
