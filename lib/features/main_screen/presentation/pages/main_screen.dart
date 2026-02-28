import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/home/presentation/pages/home_screen.dart';
import 'package:lectura/features/main_screen/presentation/provider/navigation_provider.dart';
import 'package:lectura/features/profile/presentation/pages/profile_page.dart';
import 'package:lectura/features/reading/presentation/pages/on_read_screen.dart';
import 'package:lectura/features/reading/presentation/pages/read_screen.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  static const List<Widget> _pages = [
    HomeScreen(),
    OnReadScreen(),
    ReadScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(navigationProvider);
    final currentIndex = AppTab.values.indexOf(currentTab);

    return Scaffold(
      // IndexedStack garde toutes les pages en mémoire
      // → scroll, recherche et filtres préservés au changement d'onglet
      body: IndexedStack(
        index: currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) =>
            ref.read(navigationProvider.notifier).goTo(AppTab.values[index]),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppThemes.primaryColor,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: AppTextStyle.withWeight(
          AppTextStyle.bodyMedium, 
          FontWeight.w900
        ),
        unselectedLabelStyle: AppTextStyle.bodyMedium,
        backgroundColor: Colors.white,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Iconsax.home),
            activeIcon: Icon(
              Iconsax.home,
              size: 32,
              fontWeight: FontWeight.bold,
            ),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Iconsax.book_1),
            activeIcon: Icon(
              Iconsax.book_1,
              size: 32,
              fontWeight: FontWeight.bold,
              ),
            label: 'En Cours',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.book),
            activeIcon: Icon(
              Iconsax.book,
              size: 32,
              fontWeight: FontWeight.bold,
            ),
            label: 'Lus',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.user),
            activeIcon: Icon(
              Iconsax.user,
              size: 32,
              fontWeight: FontWeight.bold,
            ),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}