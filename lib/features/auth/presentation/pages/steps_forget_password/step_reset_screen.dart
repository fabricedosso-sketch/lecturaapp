import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/providers/forget_password_provider.dart';

class StepReset extends ConsumerStatefulWidget {
  const StepReset({super.key});

  @override
  ConsumerState<StepReset> createState() => _StepResetState();
}

class _StepResetState extends ConsumerState<StepReset> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(forgetPasswordProvider);
    final notifier = ref.read(forgetPasswordProvider.notifier);

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(vertical: 120),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Créer un nouveau mot de passe',
              style: AppTextStyle.withColor(AppTextStyle.h1, Colors.black),
            ),
            const SizedBox(height: 20),
            Text(
              'Veuillez entrer votre nouveau mot de passe pour protéger votre compte',
              style: AppTextStyle.withColor(
                  AppTextStyle.bodyLarge, Colors.grey[600]!),
            ),
            const SizedBox(height: 40),

            // Nouveau mot de passe
            Text('Mot de passe',
                style: AppTextStyle.withColor(
                    AppTextStyle.buttonSmall, Colors.black)),
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              onChanged: notifier.setNewPassword,  // ← branché
              style: AppTextStyle.withColor(
                  AppTextStyle.bodySmall, Colors.black),
              decoration: InputDecoration(
                hintText: 'Veuillez écrire votre mot de passe',
                hintStyle: AppTextStyle.withColor(
                    AppTextStyle.bodySmall, Colors.grey[400]!),
                enabledBorder: const UnderlineInputBorder(
                    borderSide:
                        BorderSide(color: AppThemes.primaryColor, width: 2)),
                focusedBorder: const UnderlineInputBorder(
                    borderSide:
                        BorderSide(color: AppThemes.primaryColor, width: 2)),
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

            // Confirmer mot de passe
            Text('Confirmer votre mot de passe',
                style: AppTextStyle.withColor(
                    AppTextStyle.buttonSmall, Colors.black)),
            TextField(
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmPassword,
              onChanged: notifier.setConfirmNewPassword,  // ← branché
              style: AppTextStyle.withColor(
                  AppTextStyle.bodySmall, Colors.black),
              decoration: InputDecoration(
                hintText: 'Veuillez confirmer votre mot de passe',
                hintStyle: AppTextStyle.withColor(
                    AppTextStyle.bodySmall, Colors.grey[400]!),
                enabledBorder: const UnderlineInputBorder(
                    borderSide:
                        BorderSide(color: AppThemes.primaryColor, width: 2)),
                focusedBorder: const UnderlineInputBorder(
                    borderSide:
                        BorderSide(color: AppThemes.primaryColor, width: 2)),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureConfirmPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Colors.grey[600],
                  ),
                  onPressed: () => setState(
                    () => _obscureConfirmPassword = !_obscureConfirmPassword,
                  ),
                ),
              ),
            ),

            // Afficher l'erreur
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