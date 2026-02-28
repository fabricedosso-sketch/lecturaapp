import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/providers/auth_provider.dart';

class GeneralScreen extends ConsumerWidget {
  const GeneralScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Récupérer l'utilisateur connecté
    final currentUser = ref.watch(authStateProvider).currentUser;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Général',
          style: AppTextStyle.h2,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: Icon(
              Iconsax.edit_25,
            )
          ),
          SizedBox(width: 10)
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Center(
              child: CircleAvatar(
                  radius: 55,
                  backgroundColor: AppThemes.cardColor,
                  backgroundImage: currentUser?.avatarPath != null
                      ? FileImage(File(currentUser!.avatarPath!))
                      : null,
                  child: currentUser?.avatarPath == null
                      ? const Icon(Icons.person, size: 55, color: Colors.grey)
                      : null,
                ),
            ),
            
          ],
        ),
      ),
    );
  }
}