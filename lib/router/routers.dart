import 'package:get/get.dart';
import '../core/constant/app_route.dart';
import '../views/screens/onboarding/onboarding_screen.dart';
import '../views/screens/signin_page.dart';
import '../views/screens/signup_page.dart';
import '../views/screens/splash/splash_screen.dart';

List<GetPage<dynamic>>? routers = [
  GetPage(name: AppRoute.splash, page: () => const SplashScreen()),
  GetPage(name: AppRoute.onboarding, page: () => const OnboardingScreen()),
  GetPage(name: AppRoute.signUp, page: () => const SignUpPage()),
  GetPage(name: AppRoute.signIn, page: () => const SignInPage()),
];
