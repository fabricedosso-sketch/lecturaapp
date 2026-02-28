import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/providers/forget_password_provider.dart';

class StepForget extends ConsumerStatefulWidget {
  const StepForget({super.key});

  @override
  ConsumerState<StepForget> createState() => _StepForgetState();
}

class _StepForgetState extends ConsumerState<StepForget> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(forgetPasswordProvider.notifier);
    final formState = ref.watch(forgetPasswordProvider);

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(vertical: 120),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mot de passe oublié ?',
              style: AppTextStyle.withColor(AppTextStyle.h1, Colors.black),
            ),
            const SizedBox(height: 20),
            Text(
              'Veuillez entrer votre email pour récuperer votre compte',
              style: AppTextStyle.withColor(
                AppTextStyle.bodyLarge,
                Colors.grey[600]!,
              ),
            ),
            const SizedBox(height: 40),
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
            // ★ Afficher l'erreur si l'email n'existe pas
            if (formState.errorMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                formState.errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
