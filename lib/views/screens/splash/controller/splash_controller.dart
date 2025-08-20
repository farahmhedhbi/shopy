import 'package:get/get.dart';
import 'package:test_app/core/constant/app_route.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    Future.delayed(
      const Duration(seconds: 2),
      () => Get.offNamed(AppRoute.onboarding),
    );
    super.onInit();
  }
}
