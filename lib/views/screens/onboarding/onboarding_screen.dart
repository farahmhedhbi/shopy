import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/constant/app_route.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/logo.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Spacer(),
            const Logo(color: AppColor.white),
            const Spacer(),
            PrimaryButton(
              label: "Sign In",
              foregroundColor: AppColor.primaryColor,
              width: double.infinity,
              backgroundColor: AppColor.white,
              onPressed: () => Get.toNamed(AppRoute.signIn),
            ),
            PrimaryButton(
              label: "Sign up",
              width: double.infinity,
              onPressed: () => Get.toNamed(AppRoute.signUp),
            ),
          ],
        ),
      ),
    );
  }
}
