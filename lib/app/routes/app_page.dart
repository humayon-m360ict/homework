// lib/app/routes/app_pages.dart
import 'package:get/get.dart';

// Import route names
import '../../features/auth/presentation/page/login_screen.dart';
import '../../features/auth/presentation/page/signup_screen.dart';
import '../../features/home/presentation/page/home_screen.dart';
import '../../features/profile/presentation/page/profile_screen.dart';
import '../../features/settings/presentation/page/setting_screen.dart';
import '../binding/setting_binding.dart';
import 'app_route.dart';
import '../binding/auth_binding.dart';
import '../binding/home_binding.dart';


class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
       page: () => const LoginScreen(),

      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
    ),
  ];
}

