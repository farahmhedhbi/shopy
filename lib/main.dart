import 'package:flutter/material.dart';
import 'package:test_app/core/constant/app_fonts.dart';
import 'package:test_app/core/constant/app_route.dart';
import 'package:test_app/router/routers.dart';
import 'package:test_app/splash_screen.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Test_App',
      theme: ThemeData(
        fontFamily: AppFonts.montserrat,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.w700),
          bodyLarge: TextStyle(fontWeight: FontWeight.w500),
          bodyMedium: TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
      initialRoute: AppRoute.home,
      getPages: routers,
    );
  }
}