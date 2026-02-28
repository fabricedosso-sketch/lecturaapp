import 'package:flutter/material.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';

class SearchBarWidget extends StatefulWidget {
  final ValueChanged<String> onSearch;
  final String hintText;

  const SearchBarWidget({
    super.key,
    required this.onSearch,
    this.hintText = 'Recherche...',
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final TextEditingController _searchcontroller = TextEditingController();

  @override
  void dispose() {
    _searchcontroller.dispose();
    super.dispose();
  }

  void _submit() {
    widget.onSearch(_searchcontroller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Champ texte
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.transparent,
            ),
            child: TextField(
              controller: _searchcontroller,
              onSubmitted: (_) => _submit(), // ★ Valider avec le clavier aussi
              style: AppTextStyle.withColor(
                AppTextStyle.bodySmall,
                Colors.black,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: AppTextStyle.withColor(
                  AppTextStyle.bodySmall,
                  Colors.grey,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 14
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppThemes.secondaryColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(50)
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppThemes.secondaryColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(50)
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppThemes.secondaryColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(50)
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),

        // ★ Bouton de validation sur la même ligne
        GestureDetector(
          onTap: _submit,
          child: Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                color: AppThemes.secondaryColor,
                width: 2
              ),
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(Icons.search, color: Colors.black, size: 26),
          ),
        ),
      ],
    );
  }
}
