import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/features/auth/presentation/pages/signin_screen.dart';
import 'package:lectura/features/auth/presentation/providers/register_provider.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/step_address_screen.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/step_finalize_screen.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/step_identity_screen.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/step_profile_screen.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/step_sexual_screen.dart';

class SignUpWizzard extends ConsumerStatefulWidget  {
  const SignUpWizzard({super.key});

  @override
  ConsumerState createState() => _SignUpWizzardState();
}

class _SignUpWizzardState extends ConsumerState {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Liste des pages
  final List<Widget> _pages = [
    StepSexual(),
    StepProfile(),
    StepImageIdentity(),
    StepAddress(),
    StepFinalize(),
  ];

  Future _handleNext() async {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // ★ Dernier step : soumettre l'inscription
      final success = await ref.read(registerProvider.notifier).submitRegistration();
      if (success && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const SignInScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Écouter isLoading pour désactiver le bouton pendant la soumission
    final isLoading = ref.watch(registerProvider).isLoading;

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            physics: NeverScrollableScrollPhysics(),
            itemCount: _pages.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) => _pages[index],
          ),
          Positioned(
            top: 70,
            left: 10,
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back, 
                size: 32, 
                color: Colors.black,
              ),
              onPressed: () {
                if (_currentPage > 0) {
                  // Retour à l'étape précédente du formulaire
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  // Retour à la page hors du Wizard (ex: l'écran de bienvenue)
                  Navigator.of(context).pop();
                }
              },
            ),
          ),
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Theme.of(context).primaryColor
                        : (Colors.grey[300]),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 28,
            left: 16,
            right: 16,
            child: ElevatedButton(
              onPressed: isLoading ? null : _handleNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: isLoading
                ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                : Text(
                _currentPage < _pages.length - 1 ? 'Suivant' : 'S\'inscrire',
                style: AppTextStyle.withColor(
                  AppTextStyle.buttonMedium,
                  Colors.white,
                ),
              )
            ),
          ),
        ],
      ),
    );
  }
}
