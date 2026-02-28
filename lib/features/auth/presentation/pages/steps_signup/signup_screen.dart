import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lectura/features/auth/presentation/pages/signin_screen.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/signup_wizzard.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            const Spacer(),
            Container(
              height: 460,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
                color: Colors.white,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: 'Bienvenue à ', style: AppTextStyle.h1),
                        TextSpan(
                          text: 'Lectura',
                          style: AppTextStyle.withColor(
                            AppTextStyle.h1,
                            AppThemes.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),

                  Text(
                    'Le meilleur endroit pour capturer les idées de tes seances de lecture quotidiennes',
                    style: AppTextStyle.withColor(
                      AppTextStyle.bodyLarge,
                      Colors.grey[400]!,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 100),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const SignUpWizzard(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 100,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    child: Text(
                      'Inscris-toi',
                      style: AppTextStyle.withColor(
                        AppTextStyle.buttonLarge,
                        Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Si vous avez déjà un compte, ',
                            style: AppTextStyle.bodyLarge,
                          ),
                          TextSpan(
                            text: 'clique ici',
                            style: AppTextStyle.withColor(
                              AppTextStyle.bodyLarge,
                              AppThemes.primaryColor,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (_) => const SignInScreen(),
                                  ),
                                );
                                print('Lien cliqué');
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
