import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/pages/signin_screen.dart';
import 'package:lectura/features/auth/presentation/pages/steps_forget_password/step_forget_screen.dart';
import 'package:lectura/features/auth/presentation/pages/steps_forget_password/step_reset_screen.dart';
import 'package:lectura/features/auth/presentation/providers/forget_password_provider.dart';

class ForgetPasswordWizzard extends ConsumerStatefulWidget {
  const ForgetPasswordWizzard({super.key});

  @override
  ConsumerState<ForgetPasswordWizzard> createState() =>
      _ForgetPasswordWizzardState();
}

class _ForgetPasswordWizzardState extends ConsumerState<ForgetPasswordWizzard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = const [
    StepForget(),
    StepReset(),
  ];

  Future<void> _handleNext() async {
    final notifier = ref.read(forgetPasswordProvider.notifier);

    if (_currentPage == 0) {
      // ★ Page 0 (StepForget) : vérifier l'email avant de continuer
    final emailExists = await notifier.verifyEmail();
    if (!emailExists) return; // Bloque la navigation, l'erreur s'affiche dans StepForget

    // Email vérifié → passer à StepReset
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    } else {
      // Dernier step : soumettre la réinitialisation
      final success = await notifier.submitResetPassword();

      if (success && mounted) {
        // Réinitialiser le formulaire
        notifier.reset();

        // Afficher la confirmation puis naviguer vers SignIn
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: AppThemes.backgroundColor,
              actionsAlignment: MainAxisAlignment.center,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50)),
              title: const Icon(
                Icons.check_circle,
                size: 120, 
                color: Colors.green),
              contentTextStyle: AppTextStyle.withColor(
                        AppTextStyle.h3, 
                        Colors.black
              ),
              content: Text(
                    'Mot de passe modifié avec succès',
                    textAlign: TextAlign.center,
                  ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Ferme le dialog
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (_) => const SignInScreen()),
                      (route) => false, // Supprime tout l'historique
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppThemes.primaryColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, 
                        vertical: 10
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50)),
                  ),
                  child: Text(
                    'Se connecter',
                    style: AppTextStyle.withColor(
                        AppTextStyle.buttonMedium, Colors.white),
                  ),
                )
              ],
            );
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(forgetPasswordProvider).isLoading;

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _pages.length,
            onPageChanged: (index) =>
                setState(() => _currentPage = index),
            itemBuilder: (context, index) => _pages[index],
          ),

          // Bouton retour
          Positioned(
            top: 70,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.arrow_back,
                  size: 32, color: Colors.black),
              onPressed: () {
                if (_currentPage > 0) {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
          ),

          // Indicateur de progression
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Theme.of(context).primaryColor
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),

          // Bouton Suivant / Enregistrer
          Positioned(
            bottom: 28,
            left: 16,
            right: 16,
            child: ElevatedButton(
              onPressed: isLoading ? null : _handleNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(
                    horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)),
              ),
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2),
                    )
                  : Text(
                      _currentPage < _pages.length - 1
                          ? 'Suivant'
                          : 'Enregistrer',
                      style: AppTextStyle.withColor(
                          AppTextStyle.buttonMedium, Colors.white),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}