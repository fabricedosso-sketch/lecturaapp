import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/features/auth/presentation/providers/register_provider.dart';
import 'package:lectura/core/theme/app_textstyles.dart';

class StepSexual extends ConsumerWidget  {
  const StepSexual({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lire l'état actuel du formulaire
    final formState = ref.watch(registerProvider);
    // Obtenir l'objet pour modifier l'état
    final notifier = ref.read(registerProvider.notifier);
    
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(
          vertical: 120
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quel est votre sexe ?',
              style: AppTextStyle.withColor(
                AppTextStyle.h1, 
                Colors.black
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Selectionne ton genre ici !',
              style: AppTextStyle.withColor(
                AppTextStyle.bodyLarge, 
                Colors.grey[600]! 
              ),
            ),
            SizedBox(height: 40),
            Column(
              children: [
                RadioListTile<String>(
                  title: Text(
                    'Homme',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonSmall, 
                      Colors.black
                      ),
                    ),
                  value: 'Homme',
                  groupValue: formState.gender,
                  onChanged: (value) => notifier.setGender(value!),
                ),
                RadioListTile<String>(
                  title: Text(
                    'Femme',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonSmall, 
                      Colors.black
                      ),
                  ),
                  value: 'Femme',
                  groupValue: formState.gender,
                  onChanged: (value) => notifier.setGender(value!)
                ),
                RadioListTile<String>(
                  title: Text(
                    'Autres',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonSmall, 
                      Colors.black
                      ),
                  ),
                  value: 'Autres',
                  groupValue: formState.gender,
                  onChanged: (value) => notifier.setGender(value!)
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}