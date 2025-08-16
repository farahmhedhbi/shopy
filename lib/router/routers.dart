import 'package:get/get.dart';
import 'package:test_app/core/constant/app_route.dart';
import 'package:test_app/presentation/pages/signin_page.dart';
import 'package:test_app/presentation/pages/signup_page.dart';
import 'package:test_app/splash_screen.dart';


List<GetPage<dynamic>>? routers = [
  GetPage(name: AppRoute.home, page: () => const SplashScreen()),
  GetPage(name: AppRoute.signUp, page: () => const SignUpPage()),
  GetPage(name: AppRoute.signIn, page: () => const SignInPage()),
];