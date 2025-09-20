import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

ThemeData themeEnglish = ThemeData(
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey[50],
    iconTheme: const IconThemeData(
        color: AppColor.primaryColortwo, size: 30, weight: 20),
    centerTitle: true,
    elevation: 0,
    titleTextStyle: const TextStyle(
        // fontFamily: "Cairo",
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: AppColor.primaryColortwo),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColor.primaryColortwo,
  ),
  fontFamily: "PlayfairDisplay",
  textTheme: const TextTheme(
    headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(
      height: 2,
      fontSize: 14,
    ),
    //   bodySmall: TextStyle(
    //       color: Colors.grey,
    //       height: 2,
    //       fontSize: 10,
    //       fontWeight: FontWeight.bold),
  ),
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  useMaterial3: true,
);

// ThemeData themeArbic = ThemeData(
//   fontFamily: "Cairo",
//   textTheme: const TextTheme(
//     headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//     bodyLarge: TextStyle(
//       height: 2,
//       fontSize: 14,
//     ),
//     //   bodySmall: TextStyle(
//     //       color: Colors.grey,
//     //       height: 2,
//     //       fontSize: 10,
//     //       fontWeight: FontWeight.bold),
//   ),
//   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//   useMaterial3: true,
// );

ThemeData themeArbic = ThemeData(
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey[50],
    iconTheme: const IconThemeData(
        color: AppColor.primaryColortwo, size: 30, weight: 20),
    centerTitle: true,
    elevation: 0,
    titleTextStyle: const TextStyle(
        // fontFamily: "Cairo",
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: AppColor.primaryColortwo),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColor.primaryColortwo,
  ),
  fontFamily: "Cairo",
  textTheme: const TextTheme(
    headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(
      height: 2,
      fontSize: 14,
    ),
    //   bodySmall: TextStyle(
    //       color: Colors.grey,
    //       height: 2,
    //       fontSize: 10,
    //       fontWeight: FontWeight.bold),
  ),
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  useMaterial3: true,
);
