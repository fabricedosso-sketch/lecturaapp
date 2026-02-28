
import 'package:flutter/material.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/reading/presentation/providers/reading_filter_provider.dart';

class GenreFilterChips extends StatelessWidget {
  final String selectedGenre;
  final ValueChanged<String> onSelected;

  const GenreFilterChips({
    super.key, 
    required this.selectedGenre,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: bookGenres.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final genre = bookGenres[index];
          final isSelected = genre == selectedGenre;
          return GestureDetector(
            onTap: () => onSelected(genre),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppThemes.primaryColor : Colors.transparent,
                border: Border.all(
                  color: AppThemes.secondaryColor,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                genre,
                style: AppTextStyle.withColor(
                  AppTextStyle.labelMedium,
                  isSelected ? Colors.white : Colors.black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
   }