import 'package:flutter/services.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:flutter/material.dart';

import '../extension/color_code_extension.dart';


class AppTheme {
  const AppTheme._();

  static final lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
      primary: kLightPrimaryColor,),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: kBackgroundColor,
    dialogBackgroundColor: Colors.black,
    dialogTheme: DialogThemeData(titleTextStyle: TextStyle(color: Colors.white,fontSize: 18),contentTextStyle:TextStyle(color: Colors.white,fontSize: 14) ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(backgroundColor: Colors.white,selectedItemColor: Colors.black,selectedLabelStyle: TextStyle(color: Colors.black,fontFamily: "SF Pro",fontSize:10,fontWeight: FontWeight.w700 ),unselectedItemColor: HexColor.fromHex("#A0A0A0"),unselectedLabelStyle: TextStyle(color: HexColor.fromHex("#A0A0A0"),fontFamily: "SF Pro",fontSize:10,fontWeight: FontWeight.w700 ),selectedIconTheme: IconThemeData(color: Colors.black)),
    appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.white,
        shadowColor:  Colors.white,
        surfaceTintColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.white),
        elevation: 2,
        iconTheme: IconThemeData(color: Colors.black)
    ),
    textTheme:  TextTheme(
      bodySmall: TextStyle(color:Colors.black,fontSize: 16,fontFamily: "SF Ui Text"),
      bodyLarge: TextStyle(color: kLightTextColor,fontSize: 20,fontFamily: "SF Ui Text"),
      bodyMedium: TextStyle(color: kLightTextLabelColor,fontSize: 18,fontFamily: "SF Ui Text"),
      titleSmall: TextStyle(color: kLightTextLabelColor,fontSize: 22,fontFamily: "SF Pro"),
      titleLarge: TextStyle(color: Colors.black,fontSize: 28,fontFamily: "SF Pro"),
      titleMedium: TextStyle(color: kLightTextLabelColor,fontSize: 24,fontFamily: "SF Pro"),
      displaySmall:  TextStyle(color: kLightTextColor,fontSize: 32,fontFamily: "SF Pro Display"),
      displayMedium:  TextStyle(color: kLightTextColor,fontSize: 36,fontFamily: "SF Pro Display"),
      displayLarge:  TextStyle(color: kLightCommonTextColor,fontSize: 40,fontFamily: "SF Pro Display"),
      headlineSmall:  TextStyle(color: kLightTextLabelColor,fontSize: 42,fontFamily: "SF Pro Display"),
      headlineMedium:  TextStyle(color: kLightTextLabelColor,fontSize: 46,fontFamily: "SF Pro Display"),
      headlineLarge:  TextStyle(color: kLightTextLabelColor,fontSize: 52,fontFamily: "SF Pro Display"),
      labelSmall: TextStyle(color: kLightTextColor,fontSize: 14,fontFamily: "SF Ui Text"),
      labelMedium: TextStyle(color:kLightCommonInputHintText,fontSize: 16,fontFamily: "SF Ui Text"),
      labelLarge: TextStyle(color: kLightTextLabelColor,fontSize: 18,fontFamily: "SF Ui Text"),
    ),

    bottomSheetTheme: BottomSheetThemeData(backgroundColor: HexColor.fromHex("#F5F5F5"),dragHandleColor: HexColor.fromHex("#3C434D").withOpacity(0.24)),
    iconTheme: IconThemeData(color: Colors.black),
    hintColor:HexColor.fromHex("#3C434D"),
    inputDecorationTheme:  InputDecorationTheme( filled: true,
        fillColor: HexColor.fromHex("#F0F0F0"),
        labelStyle: TextStyle(fontFamily: "SF Ui Text",color: kLightCommonTextColor,fontSize: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
              color: kLightInputTextBackgroundColor
          ),

        ),
        enabledBorder:OutlineInputBorder(borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
              color:kLightInputTextBackgroundColor
          ),

        ),
        outlineBorder: BorderSide(
            color: kLightInputTextBackgroundColor
        ),
        hintStyle: TextStyle(fontFamily: "SF Ui Text",color: kLightCommonInputHintText,fontSize: 18)
    ),

    textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: kLightInputTextBackgroundColor)),


  );

  static final darkTheme = ThemeData(

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
      primary: kDarkBackgroundColor,),
    brightness: Brightness.dark,
    primaryColor:kDarkBackgroundColor ,
    dialogBackgroundColor: Colors.white,
    dialogTheme: DialogThemeData(titleTextStyle: TextStyle(color: Colors.black,fontSize: 18),contentTextStyle:TextStyle(color: Colors.black,fontSize: 14) ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: kDarkBackgroundColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(backgroundColor: Colors.black,selectedItemColor: Colors.white,unselectedItemColor: HexColor.fromHex("#A0A0A0"),selectedIconTheme: IconThemeData(color: Colors.white)),
    appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: Colors.black,
        shadowColor:  Colors.black,
        surfaceTintColor: Colors.black,
        systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.black),
        elevation: 2,
        iconTheme: IconThemeData(color: Colors.white)
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.white,
      selectionColor: Colors.white24,
      selectionHandleColor: Colors.white,
    ),

    textTheme:  TextTheme(
      bodySmall: TextStyle(color: Colors.white,fontSize: 16,fontFamily: "SF Ui Text"),
      bodyLarge: TextStyle(color: Colors.white,fontSize: 20,fontFamily: "SF Ui Text"),
      bodyMedium: TextStyle(color: Colors.white,fontSize: 18,fontFamily: "SF Ui Text"),
      titleSmall: TextStyle(color: Colors.white,fontSize: 22,fontWeight: FontWeight.bold,fontFamily: "SF Pro"),
      titleLarge: TextStyle(color: Colors.white,fontSize: 28,fontWeight: FontWeight.bold,fontFamily: "SF Pro"),
      titleMedium: TextStyle(color: Colors.white,fontSize: 24,fontWeight: FontWeight.w200,fontFamily: "SF Pro"),
      displaySmall:  TextStyle(color: Colors.white,fontSize: 32, fontFamily: "SF Pro Display",fontWeight: FontWeight.bold),
      displayMedium:  TextStyle(color: Colors.white,fontSize: 36,fontFamily: "SF Pro Display"),
      displayLarge:  TextStyle(color: Colors.white,fontSize: 40,fontFamily: "SF Pro Display"),
      headlineSmall:  TextStyle(color: Colors.white,fontSize: 42,fontFamily: "SF Pro Display"),
      headlineMedium:  TextStyle(color: Colors.white,fontSize: 46,fontFamily: "SF Pro Display"),
      headlineLarge:  TextStyle(color: Colors.white,fontSize: 52,fontFamily: "SF Pro Display"),
      labelSmall: TextStyle(color: Colors.white,fontSize: 12,fontFamily: "SF Ui Text"),
      labelMedium: TextStyle(color: kLightCommonInputHintText,fontSize: 14,fontFamily: "SF Ui Text"),
      labelLarge: TextStyle(color: Colors.white,fontSize: 15,fontFamily: "SF Ui Text"),
    ),
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: HexColor.fromHex("#2A292C"),dragHandleColor: HexColor.fromHex("#EBEBF5").withOpacity(0.3)),
    hintColor:HexColor.fromHex("#A0A0A0"),
    inputDecorationTheme:  InputDecorationTheme( filled: true,
      fillColor: kDarkInputTextBackgroundColor,

      border: OutlineInputBorder(borderRadius: BorderRadius.circular(4.0),
        borderSide: BorderSide(
            color: kDarkInputTextBackgroundColor
        ),

      ),
      enabledBorder:OutlineInputBorder(borderRadius: BorderRadius.circular(4.0),
        borderSide: BorderSide(
            color:kDarkInputTextBackgroundColor
        ),

      ),
      outlineBorder: BorderSide(
          color: kDarkInputTextBackgroundColor
      ),
    ),
    textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: kDarkSecondaryColor)),
  );

}
