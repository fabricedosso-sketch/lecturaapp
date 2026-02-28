import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:lectura/features/auth/presentation/providers/register_provider.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';

class StepAddress extends ConsumerStatefulWidget {
  const StepAddress({super.key});

  @override
  ConsumerState createState() => _StepAddressState();
}

class _StepAddressState extends ConsumerState {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _numberPhoneController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _numberPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              'Où vous joindre ?',
              style: AppTextStyle.withColor(AppTextStyle.h1, Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              'Compléter votre profil',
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
                  'Email',
                  style: AppTextStyle.withColor(
                    AppTextStyle.buttonSmall,
                    Colors.black,
                  ),
                ),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  onChanged: notifier.setEmail,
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
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Numéro',
                  style: AppTextStyle.withColor(
                    AppTextStyle.buttonSmall,
                    Colors.black,
                  ),
                ),
                IntlPhoneField(
                  controller: _numberPhoneController,
                  languageCode: 'fr',
                  keyboardType: TextInputType.phone,
                  searchText: 'Recherche un pays',
                  dropdownTextStyle: AppTextStyle.withColor(
                    AppTextStyle.bodySmall,
                    Colors.black,
                  ),
                  dropdownIcon: Icon(Icons.arrow_outward_outlined),
                  dropdownDecoration: BoxDecoration(),
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall,
                    Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Veuillez entrer votre numéro',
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
                  ),
                  // IntlPhoneField retourne le numéro complet avec l'indicatif pays
                  onChanged: (phone) {
                    notifier.setPhoneNumber(phone.completeNumber);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
