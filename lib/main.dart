import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/constant/app_fonts.dart';
import 'router/routers.dart';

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
      ),
      getPages: routers,
    );
  }
}
