import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/features/auth/presentation/providers/register_provider.dart';

class StepFinalize extends ConsumerStatefulWidget {
  const StepFinalize({super.key});

  @override
  ConsumerState createState() => _StepFinalizeState();
}

class _StepFinalizeState extends ConsumerState {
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
    final formState = ref.watch(registerProvider);
    final notifier = ref.read(registerProvider.notifier);

    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(vertical: 120),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Créer votre compte',
              style: AppTextStyle.withColor(AppTextStyle.h1, Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              'Terminer votre inscription',
              style: AppTextStyle.withColor(
                AppTextStyle.bodyLarge,
                Colors.grey[600]!,
              ),
            ),
            SizedBox(height: 40),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                  onChanged: notifier.setPassword,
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
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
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
              ],
            ),
            SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Confirmer votre mot de passe',
                  style: AppTextStyle.withColor(
                    AppTextStyle.buttonSmall,
                    Colors.black,
                  ),
                ),
                TextField(
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirmPassword,
                  onChanged: notifier.setConfirmPassword,
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall,
                    Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Veuillez confirmer votre mot de passe',
                    hintStyle: AppTextStyle.withColor(
                      AppTextStyle.bodySmall,
                      Colors.grey[400]!,
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey[600],
                      ),
                      onPressed: () => setState(
                        () =>
                            _obscureConfirmPassword = !_obscureConfirmPassword,
                      ),
                    ),
                  ),
                ),
                // Afficher l'erreur si présente
                if (formState.errorMessage != null) ...[
                  const SizedBox(height: 16),
                  Text(
                    formState.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
