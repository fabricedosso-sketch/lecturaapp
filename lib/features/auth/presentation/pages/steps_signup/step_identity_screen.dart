import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/providers/register_provider.dart';

class StepImageIdentity extends ConsumerStatefulWidget  {
  const StepImageIdentity({super.key});

  @override
  ConsumerState  createState() => _StepImageIdentityState();
}

class _StepImageIdentityState extends ConsumerState  {
  final ImagePicker _picker = ImagePicker();
  
  // Fonction pour recuperer l'image
  Future<void> _pickImage(ImageSource source) async {
    final XFile? selectedImage = await _picker.pickImage(source: source);
    if (selectedImage != null) {
      final file = File(selectedImage.path);
      // ★ Stocker dans le provider au lieu d'un setState isolé
      ref.read(registerProvider.notifier).setAvatarFile(file);
      if(mounted) Navigator.pop(context); // Ferme le menu après sélection
    }
  }

  // Affiche le menu de choix (Caméra ou Galerie)
  void _showPickerOptions() {
    showModalBottomSheet(
      backgroundColor: AppThemes.backgroundColor,
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(
                'Galerie',
                style: AppTextStyle.withColor(
                  AppTextStyle.bodyMedium, 
                  Colors.black
                  ),
                ),
              subtitle: Text(
                'Choisissez parmi vos photos dans votre Galerie',
                style: AppTextStyle.withColor(
                AppTextStyle.bodySmall, 
                Colors.grey[400]!
              ),
              ),
              onTap: () => _pickImage(ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(
                'Appareil photo',
                style: AppTextStyle.withColor(
                  AppTextStyle.bodyMedium, 
                  Colors.black
                  ),
                ),
              subtitle: Text(
              'Ouvrez votre caméra pour capturer une nouvelle photo',
              style: AppTextStyle.withColor(
                AppTextStyle.bodySmall, 
                Colors.grey[400]!
              ),
              ),
              onTap: () => _pickImage(ImageSource.camera),
            ),
          ],
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    // Lire le fichier depuis le provider
    final avatarFile = ref.watch(registerProvider).avatarFile;

    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(vertical: 120),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Comment vous êtes ?',
              style: AppTextStyle.withColor(AppTextStyle.h1, Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              'Ajouter une photo de vous ici !',
              style: AppTextStyle.withColor(
                AppTextStyle.bodyLarge,
                Colors.grey[600]!,
              ),
            ),
            SizedBox(height: 80),
            GestureDetector(
              onTap: () => _showPickerOptions(),
              child: Container(
                height: MediaQuery.sizeOf(context).height * 0.4,
                alignment: Alignment.center,
                padding: avatarFile == null
                    ? const EdgeInsets.all(40)
                    : EdgeInsets.zero,
                decoration: BoxDecoration(
                  border: Border.all(width: 2, color: AppThemes.primaryColor),
                  borderRadius: BorderRadius.circular(50),
                  image: avatarFile != null
                    ? DecorationImage(
                      image: FileImage(avatarFile),
                      fit: BoxFit.cover
                    )
                    : null
                ),
                child: avatarFile == null
                    ? Icon(Icons.camera_alt, size: 100)
                    : const SizedBox.shrink(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
