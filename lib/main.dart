import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/constants/app_constants.dart';
import 'package:lectura/features/auth/presentation/pages/splash_screen.dart';
import 'package:lectura/features/home/presentation/pages/home_screen.dart';
import 'package:lectura/features/auth/presentation/pages/onboarding_screen.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/signup_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: LecturaApp(),
    ),
  );
}

class LecturaApp extends StatelessWidget {
  const LecturaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: AppThemes.theme,  
      home: const SplashScreen(),
      routes: {
        AppConstants.onboardingRoute: (context) => const OnboardingScreen(),
        AppConstants.registerRoute: (context) => const SignUpScreen(),
        AppConstants.homeRoute: (context) => const HomeScreen(),
      },
    );
  }
}


