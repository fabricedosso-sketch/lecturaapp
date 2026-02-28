
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/pages/signin_screen.dart';
import 'package:lectura/features/auth/presentation/providers/auth_provider.dart';
import 'package:lectura/features/profile/presentation/pages/general_page.dart';
import 'package:lectura/features/profile/presentation/pages/security_page.dart';
import 'package:lectura/features/profile/presentation/widgets/profile_menu_item.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Récupérer l'utilisateur connecté
    final currentUser = ref.watch(authStateProvider).currentUser;

    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Profil',
          style: AppTextStyle.withColor(AppTextStyle.h2, Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),
      
          // ★ Avatar circulaire
          CircleAvatar(
            radius: 55,
            backgroundColor: AppThemes.cardColor,
            backgroundImage: currentUser?.avatarPath != null
                ? FileImage(File(currentUser!.avatarPath!))
                : null,
            child: currentUser?.avatarPath == null
                ? const Icon(Icons.person, size: 55, color: Colors.grey)
                : null,
          ),
          const SizedBox(height: 16),
      
          // ★ Nom complet depuis AuthState
          Text(
            currentUser?.fullName ?? '',
            style: AppTextStyle.withColor(AppTextStyle.h3, Colors.black),
          ),
          const SizedBox(height: 4),
          Text(
            currentUser?.email ?? '',
            style: AppTextStyle.withColor(AppTextStyle.bodySmall, Colors.grey),
          ),
          const SizedBox(height: 40),
      
          // ★ Menu items
          ProfileMenuItem(
            icon: Icons.person_outline,
            label: 'Général',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const GeneralScreen()),
            ),
          ),
          ProfileMenuItem(
            icon: Icons.lock_outline,
            label: 'Sécurité',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SecurityScreen()),
            ),
          ),
          ProfileMenuItem(
            icon: Icons.send_outlined,
            label: 'Partager',
            onTap: () {
              // TODO: implémenter le partage
            },
          ),
          ProfileMenuItem(
            icon: Icons.help_outline,
            label: 'Centre d\'aide',
            onTap: () {
              // TODO: implémenter le centre d'aide
            },
          ),
          ProfileMenuItem(
            icon: Icons.settings_outlined,
            label: 'Paramètres',
            onTap: () {
              // TODO: implémenter les paramètres
            },
          ),
      
          // ★ Déconnexion
          ProfileMenuItem(
            icon: Icons.power_settings_new_outlined,
            label: 'Déconnexion',
            iconColor: AppThemes.primaryColor,
            labelColor: Colors.black,
            onTap: () => _showLogoutDialog(context, ref),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Déconnexion',
          style: AppTextStyle.withColor(AppTextStyle.h3, Colors.black),
        ),
        content: Text(
          'Voulez-vous vraiment vous déconnecter ?',
          style: AppTextStyle.withColor(AppTextStyle.bodyMedium, Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Annuler',
              style: AppTextStyle.withColor(
                  AppTextStyle.buttonSmall, Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // 1. Déconnecter l'utilisateur
              ref.read(authStateProvider.notifier).logout();
              // 2. Revenir à SignInScreen en supprimant tout l'historique
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const SignInScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppThemes.primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50)),
            ),
            child: Text(
              'Déconnexion',
              style: AppTextStyle.withColor(
                  AppTextStyle.buttonSmall, Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}