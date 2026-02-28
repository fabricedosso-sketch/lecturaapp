import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/providers/register_provider.dart';

class StepProfile extends ConsumerStatefulWidget  {
  // ConsumerStatefulWidget car on a besoin des TextEditingController
  const StepProfile({super.key});

  @override
  ConsumerState  createState() => _StepProfileState();
}

class _StepProfileState extends ConsumerState  {
  // Les controllers restent locaux (ils gèrent uniquement l'affichage du champ)
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _datePickerController = TextEditingController();
  DateTime _currentDateTime = DateTime.now();

  @override
  void dispose()  {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _datePickerController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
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
              'Qui êtes-vous ?',
              style: AppTextStyle.withColor(
                AppTextStyle.h1, 
                Colors.black
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Ajouter vos informations ici !',
              style: AppTextStyle.withColor(
                AppTextStyle.bodyLarge, 
                Colors.grey[600]! 
              ),
            ),
            SizedBox(height: 40),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nom',
                  style: AppTextStyle.withColor(
                      AppTextStyle.buttonSmall, 
                      Colors.black
                      ),
                ),
                TextField(
                  controller: _lastNameController,
                  onChanged: notifier.setLastName,
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall, 
                    Colors.black
                  ),
                  decoration: InputDecoration(
                    hintText: 'Veuillez écrire votre nom',
                    hintStyle: AppTextStyle.withColor(
                      AppTextStyle.bodySmall, 
                      Colors.grey[400]!
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2
                      )
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2
                      )
                    )
                  ),
                )
              ],
            ),
            SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Prénom',
                  style: AppTextStyle.withColor(
                      AppTextStyle.buttonSmall, 
                      Colors.black
                      ),
                ),
                TextField(
                  controller: _firstNameController,
                  onChanged: notifier.setFirstName,
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall, 
                    Colors.black
                  ),
                  decoration: InputDecoration(
                    hintText: 'Veuillez écrire votre/vos prénom(s)',
                    hintStyle: AppTextStyle.withColor(
                      AppTextStyle.bodySmall, 
                      Colors.grey[400]!
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2
                      )
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2
                      )
                    )
                  ),
                )
              ],
            ),
            SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Date de naissance',
                  style: AppTextStyle.withColor(
                      AppTextStyle.buttonSmall, 
                      Colors.black
                      ),
                ),
                TextField(
                  controller: _datePickerController,
                  readOnly: true,
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall, 
                    Colors.black
                  ),
                  decoration: InputDecoration(
                    hintText: 'Veuillez une date de naissance',
                    hintStyle: AppTextStyle.withColor(
                      AppTextStyle.bodySmall, 
                      Colors.grey[400]!
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2
                      )
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppThemes.primaryColor,
                        width: 2
                      )
                    )
                  ),
                  onTap: () {
                    showDatePicker(
                      context: context, 
                      initialDate: _currentDateTime,
                      firstDate: DateTime(1900), 
                      lastDate: _currentDateTime
                    ).then((selectedDate) {
                      if (selectedDate != null) {
                      setState(() {    
                        _datePickerController.text = "${selectedDate.day} / ${selectedDate.month} / ${selectedDate.year}";               
                      });
                      // Stocker dans le provider
                      notifier.setBirthDate(selectedDate);
                    }
                    }) ;
                    
                  },
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}