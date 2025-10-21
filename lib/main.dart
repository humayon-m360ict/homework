import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_route.dart';

import 'features/auth/presentation/page/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rocket Login',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: AppRoutes.login,
      getPages: [
        GetPage(
          name: AppRoutes.login,
          page: () => const LoginScreen(),
        ),
        GetPage(
          name: AppRoutes.signup,
          page: () => const Placeholder(), // replace with SignupScreen()
        ),
        GetPage(
          name: AppRoutes.home,
          page: () => const Placeholder(),
        ),
      ],
    );
  }
}



