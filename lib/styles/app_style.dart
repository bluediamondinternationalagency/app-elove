import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../data/cache/palette.dart';

class Styles {

  static ThemeData themeData(bool isDark) {
    return ThemeData(
        fontFamily: 'Aileron',
        primarySwatch: Colors.blue,
        primaryColor: primaryColor,
        visualDensity: VisualDensity.adaptivePlatformDensity,

        colorScheme: isDark? ColorScheme.dark(
          primary: primaryColor,
          secondary: const Color(0xFFF0EBEB),
          onPrimary: const Color(0xFFCCBCBC),
          brightness: Brightness.dark
        ): ColorScheme.light(
          primary: primaryColor,
          secondary: const Color(0xFFF0EBEB),
          onPrimary: const Color(0xFFCCBCBC),
          brightness: Brightness.light
        ),
        unselectedWidgetColor: isDark? Colors.white: Colors.black,

        indicatorColor: const Color(0xffCBDCF8),
        // buttonColor:const Color(0xff3B3B3B) : const Color(0xffF1F5FB),

        splashColor: primaryColor.withOpacity(0.2),
        highlightColor: primaryColor.withOpacity(0.2),
        hoverColor: const Color(0xff4285F4),
        hintColor: const Color(0xFF898A8D),
        focusColor: const Color(0xffA8DAB5),
        dividerColor: const Color(0xB0CCBCBC),
        disabledColor: const Color(0xFFBFACAC),
        iconTheme: IconThemeData(
          color: isDark? Colors.white: textColorLightMode
        ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            color: isDark? Colors.white : textColorLightMode,
            fontSize: 14.sp,
            fontFamily: 'Aileron',
            fontWeight: FontWeight.normal,
          ),
          bodyLarge: TextStyle(
            color: isDark? Colors.white : textColorLightMode,
            fontSize: 24.sp,
            fontFamily: 'Aileron',
            fontWeight: FontWeight.w700,
          ),
          titleLarge: TextStyle(
            fontSize: 16.sp,
            fontFamily: 'Aileron',
            fontWeight: FontWeight.w700,
            color: isDark? Colors.white : textColorLightMode
          ),
          // subtitle2: TextStyle(
          //     fontSize: 24.sp,
          //     fontWeight: FontWeight.w700,
          //     color: isDark? Colors.white : textColor
          // ),
        ),
        cardColor: isDark? Colors.black: Colors.white,
        canvasColor: Colors.grey[50],
        appBarTheme:  AppBarTheme(
          elevation: 0.0,
          scrolledUnderElevation : 0.0,
          // systemOverlayStyle: isDark == true? SystemUiOverlayStyle.light: SystemUiOverlayStyle.dark,
          color: Colors.transparent,
          foregroundColor: Colors.black,
          iconTheme: IconThemeData(color: textColorLightMode),
          titleTextStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: isDark? Colors.white : textColorLightMode,
            fontFamily: 'Aileron',
          ),
        ),
        scaffoldBackgroundColor: isDark?
        Colors.black87:
        Colors.white,
        shadowColor: Colors.grey
    );

  }
}