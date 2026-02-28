import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/auth/presentation/providers/auth_provider.dart';
import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/books/presentation/providers/book_provider.dart';
import 'package:lectura/features/home/presentation/pages/add_book_page.dart';
import 'package:lectura/features/home/presentation/widgets/horizontal_book_list.dart';
import 'package:lectura/features/home/presentation/widgets/section_header.dart';
import 'package:lectura/features/main_screen/presentation/provider/navigation_provider.dart';

class HomeScreen extends ConsumerStatefulWidget  {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Charger les livres dès que la page s'affiche
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userId = ref.read(authStateProvider).currentUser?.id;
      if (userId != null) {
        ref.read(booksProvider.notifier).loadBooks(userId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Récupérer l'utilisateur connecté depuis AuthState
    final currentUser = ref.watch(authStateProvider).currentUser;
    final booksState = ref.watch(booksProvider);

    // // Charger les livres au premier affichage
    // ref.listen(authStateProvider, (_, next) {
    //   if (next.currentUser != null) {
    //     ref.read(booksProvider.notifier).loadBooks(next.currentUser!.id!);
    //   }
    // });

    // Filtrer les livres en cours et les lus
    final onRead = booksState.books
        .where((b) => b.status == ReadingStatus.reading)
        .toList();
    final read = booksState.books
        .where((b) => b.status == ReadingStatus.finished)
        .toList();

    return Scaffold(
      // bottomNavigationBar: BottomNavigationBar(
      //   items:
      // ),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.fromLTRB(10, 60, 10, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Bienvenue, ',
                                style: AppTextStyle.withColor(
                                  AppTextStyle.h1,
                                  Colors.black,
                                ),
                              ),
                              TextSpan(
                                text: '${currentUser?.firstName ?? ''}',
                                style: AppTextStyle.withColor(
                                  AppTextStyle.h1,
                                  AppThemes.primaryColor,
                                ),
                              ),
                              TextSpan(
                                text: ' !',
                                style: AppTextStyle.withColor(
                                  AppTextStyle.h1,
                                  Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Ton univers littéraire t’attends au chaud.",
                          style: AppTextStyle.h3,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AddBookPage(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 80,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: Text(
                        'Ajouter une lecture',
                        style: AppTextStyle.withColor(
                          AppTextStyle.buttonMedium,
                          Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                    Column(
                      children: [
                        SectionHeader(
                          title: "Mes livres en cours",
                          onTap: () => ref
                              .read(navigationProvider.notifier)
                              .goToOnRead(),
                        ),
                        Text(
                          "Suivez votre progression et plongez dans de nouvelles histoires.",
                          style: AppTextStyle.bodyMediumItalic,
                        ),
                        const SizedBox(height: 5),
                        // Grille horizontale des livres en cours
                        HorizontalBookList(books: onRead),
                        // GridView.builder(
                        //   scrollDirection: Axis.horizontal,
                        //   gridDelegate:
                        //       const SliverGridDelegateWithFixedCrossAxisCount(
                        //         crossAxisCount: 3,
                        //         crossAxisSpacing: 2,
                        //         mainAxisSpacing: 2,
                        //         childAspectRatio: 1,
                        //       ),
                        //   itemBuilder: (context, index) {
                        //     return GestureDetector(
                        //       onTap: () {},
                        //       child: ClipRRect(
                        //         borderRadius: BorderRadius.circular(20),
                        //         child: Image.asset(
                        //           myImagesBookOnRead[index], // Affiche l'image correspondant à l'index actuel
                        //           fit: BoxFit.cover,
                        //         ),
                        //       ),
                        //     );
                        //   },
                        // ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Column(
                      children: [
                        SectionHeader(
                          title: "Mes livres lus",
                          onTap: () {
                            // Naviguer vers l'onglet Lus
                            ref.read(navigationProvider.notifier).goToRead();
                          },
                        ),
                        Text(
                          "Rétrouvez vos lectures passées et revivez chaque aventure.",
                          style: AppTextStyle.bodyMediumItalic,
                        ),
                        const SizedBox(height: 5),
                        HorizontalBookList(books: read),
                        const SizedBox(height: 32),
                        // GridView.builder(
                        //   scrollDirection: Axis.horizontal,
                        //   gridDelegate:
                        //       const SliverGridDelegateWithFixedCrossAxisCount(
                        //         crossAxisCount: 3,
                        //         crossAxisSpacing: 2,
                        //         mainAxisSpacing: 2,
                        //         childAspectRatio: 1,
                        //       ),
                        //   itemBuilder: (context, index) {
                        //     return GestureDetector(
                        //       onTap: () {},
                        //       child: ClipRRect(
                        //         borderRadius: BorderRadius.circular(20),
                        //         child: Image.asset(
                        //           myImagesBookRead[index], // Affiche l'image correspondant à l'index actuel
                        //           fit: BoxFit.cover,
                        //         ),
                        //       ),
                        //     );
                        //   },
                        // ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
