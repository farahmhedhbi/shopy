import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:test_app/core/constant/app_color.dart';
import 'package:test_app/core/constant/app_image.dart';
import 'package:test_app/core/constant/app_fonts.dart';
import 'package:test_app/core/constant/app_route.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: Center(
        child: Column(
          
          children: [Spacer(),
             SvgPicture.asset(
                    AppImage.logo,
                    width: 200,
                    height: 70,
                  ),
                  Spacer(),
                  ElevatedButton(
                      onPressed: () {
                        Get.toNamed(AppRoute.signIn);
                      },
                      child: const Text(
                        "Sign in",
                        style: TextStyle(color: AppColor.primaryColor,
                        fontFamily: AppFonts.montserrat,
                        fontWeight: FontWeight.bold,
                        fontSize: 16 ),
                      ),
                      style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        backgroundColor: AppColor.white,
                        fixedSize: Size(303, 60),
                      ),
                    ),
                   ElevatedButton(
                      onPressed: () {
                        Get.toNamed(AppRoute.signUp);
                      },
                      child: const Text(
                        "Sign up",
                        style: TextStyle(color: AppColor.white,
                        fontFamily: AppFonts.montserrat,
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,shadowColor: Colors.transparent,
                        elevation: 0,
                        fixedSize: Size(303, 60),
                        ),
                      ),
                    SizedBox(height: 30)
          ],
        ),
      ),
      
    );
  }
}