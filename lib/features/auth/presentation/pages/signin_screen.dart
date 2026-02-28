import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/pages/steps_forget_password/forget_password_wizzard.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/signup_screen.dart';
import 'package:lectura/features/auth/presentation/providers/auth_provider.dart';
import 'package:lectura/features/main_screen/presentation/pages/main_screen.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(signInProvider);
    final notifier = ref.read(signInProvider.notifier);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.symmetric(vertical: 120),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello,',
                  style: AppTextStyle.withColor(AppTextStyle.h1, Colors.black),
                ),
                const SizedBox(height: 20),
                Text(
                  'Veuillez entrer votre email et votre mot de passe pour vous connecter',
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodyLarge,
                    Colors.grey[600]!,
                  ),
                ),
                const SizedBox(height: 40),

                // Champ Email
                Text(
                  'Email',
                  style: AppTextStyle.withColor(
                    AppTextStyle.buttonSmall,
                    Colors.black,
                  ),
                ),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: notifier.setEmail, // ← branché
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall,
                    Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Veuillez écrire votre email',
                    hintStyle: AppTextStyle.withColor(
                      AppTextStyle.bodySmall,
                      Colors.grey[400]!,
                    ),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Champ Mot de passe
                Text(
                  'Mot de passe',
                  style: AppTextStyle.withColor(
                    AppTextStyle.buttonSmall,
                    Colors.black,
                  ),
                ),
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  onChanged: notifier.setPassword, // ← branché
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall,
                    Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Veuillez écrire votre mot de passe',
                    hintStyle: AppTextStyle.withColor(
                      AppTextStyle.bodySmall,
                      Colors.grey[400]!,
                    ),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey[600],
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Lien mot de passe oublié
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const ForgetPasswordWizzard(),
                          ),
                        );
                      },
                      child: Text(
                        'Mot de passe oublié',
                        style: AppTextStyle.withColor(
                          AppTextStyle.bodyLarge,
                          AppThemes.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),

                // Afficher l'erreur
                if (formState.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    formState.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ],
            ),
          ),

          // Bouton Se connecter
          Positioned(
            bottom: 120,
            left: 16,
            right: 16,
            child: ElevatedButton(
              onPressed: formState.isLoading
                  ? null
                  : () async {
                      final success = await notifier.submitSignIn();
                      if (success && mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const MainScreen()),
                          (route) => false, // Supprime tout l'historique
                        );
                      }
                    },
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
              child: formState.isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      'Se connecter',
                      style: AppTextStyle.withColor(
                        AppTextStyle.buttonMedium,
                        Colors.white,
                      ),
                    ),
            ),
          ),

          // Lien inscription
          Positioned(
            bottom: 60,
            left: 16,
            right: 16,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Si vous n\'avez pas un compte, ',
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
                              builder: (_) => const SignUpScreen(),
                            ),
                          );
                        },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
