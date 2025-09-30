import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../main.dart';

ThemeData theme = Theme.of(navigatorKey.currentState!.context);

class AppColors {
  static Color primaryDarkColor = const Color(0xff101720);
  static Color primaryTextDarkColor = const Color(0xffF5F5F5);
  static Color primaryLightColor = const Color(0xFFFFFFff);
  static Color primaryTextLightColor = const Color(0xff101720);
  static Color primaryGrayLightColor = const Color(0xff78797B);
  static Color primaryGrayDarkColor = const Color(0xff8A8D93);
}

class AppTheme {
  static String? _fontFamily = language == 'ar'
      ? GoogleFonts.montserrat(fontWeight: FontWeight.w600).fontFamily
      : GoogleFonts.montserrat(fontWeight: FontWeight.w600).fontFamily;

  static ThemeData lightTheme = ThemeData(
      pageTransitionsTheme: PageTransitionsTheme(builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      }),
      fontFamily: _fontFamily,
      scaffoldBackgroundColor: AppColors.primaryLightColor,
      useMaterial3: false,
      primaryColor: AppColors.primaryLightColor,
      primaryColorDark: AppColors.primaryDarkColor,
      primaryColorLight: const Color(0xffe5e5e5),
      dividerColor: AppColors.primaryGrayLightColor,
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        extendedPadding: EdgeInsets.all(0),
      ),
      appBarTheme: AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        iconTheme: IconThemeData(
          color: Colors.black, // أيقونات سوداء في الوضع الفاتح
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryLightColor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.transparent,
        selectedLabelStyle: const TextStyle(fontSize: 10),
        unselectedLabelStyle: const TextStyle(fontSize: 1),
        selectedIconTheme:
        IconThemeData(color: AppColors.primaryDarkColor, size: 21.sp),
        elevation: 5,
        unselectedIconTheme:
        IconThemeData(size: 20.sp, color: const Color(0xff808B9A)),
      ),
      listTileTheme: ListTileThemeData(
          iconColor: const Color(0xff526370),
          enableFeedback: true,
          titleTextStyle: TextStyle(
              color: const Color(0xff010101),
              fontSize: 14.sp,
              height: 1.3,
              fontWeight: FontWeight.bold,
              fontFamily: _fontFamily),
          textColor: const Color(0xff010101)),
      textTheme: TextTheme(
        bodySmall: TextStyle(
            color: AppColors.primaryTextLightColor,
            fontSize: 15.sp,
            height: 1.3,
            fontWeight: FontWeight.bold,
            fontFamily: _fontFamily),
        bodyMedium: TextStyle(
            color: AppColors.primaryTextLightColor,
            fontSize: 17.sp,
            height: 1.3,
            fontWeight: FontWeight.bold,
            fontFamily: _fontFamily),
        bodyLarge: TextStyle(
            color: AppColors.primaryTextLightColor,
            fontSize: 19.sp,
            height: 1.3,
            fontWeight: FontWeight.bold,
            fontFamily: _fontFamily),
      ));

  static ThemeData darkTheme = ThemeData(
      pageTransitionsTheme: PageTransitionsTheme(builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      }),
      fontFamily: _fontFamily,
      scaffoldBackgroundColor: AppColors.primaryDarkColor,
      useMaterial3: false,
      primaryColor: AppColors.primaryDarkColor,
      primaryColorDark: AppColors.primaryLightColor,
      primaryColorLight: const Color(0x9e0b1321),
      dividerColor: AppColors.primaryGrayDarkColor,
      appBarTheme: AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        iconTheme: IconThemeData(
          color: Colors.white, // أيقونات بيضاء في الوضع الداكن
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryDarkColor,
        unselectedItemColor: const Color(0xff808B9A),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.transparent,
        selectedLabelStyle: const TextStyle(fontSize: 10),
        unselectedLabelStyle: const TextStyle(fontSize: 1),
        selectedIconTheme: IconThemeData(color: Colors.white, size: 21.sp),
        elevation: 5,
        unselectedIconTheme:
        IconThemeData(size: 20.sp, color: const Color(0xff808B9A)),
      ),
      listTileTheme: ListTileThemeData(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          iconColor: const Color(0xff72777C),
          enableFeedback: true,
          titleAlignment: ListTileTitleAlignment.titleHeight,
          titleTextStyle: TextStyle(
              color: const Color(0xffE8EAEB),
              fontSize: 14.sp,
              height: 1.3,
              fontWeight: FontWeight.bold,
              fontFamily: _fontFamily),
          textColor: const Color(0xffE8EAEB)),
      textTheme: TextTheme(
        bodySmall: TextStyle(
            color: AppColors.primaryTextDarkColor,
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
            height: 1.3,
            fontFamily: _fontFamily),
        bodyMedium: TextStyle(
            color: AppColors.primaryTextDarkColor,
            fontSize: 17.sp,
            fontWeight: FontWeight.bold,
            height: 1.3,
            fontFamily: _fontFamily),
        bodyLarge: TextStyle(
            color: AppColors.primaryTextDarkColor,
            fontSize: 19.sp,
            fontWeight: FontWeight.bold,
            height: 1.3,
            fontFamily: _fontFamily),
      ));
}