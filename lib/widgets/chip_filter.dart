
import 'package:flutter/material.dart';

class ChipFilter extends StatelessWidget {
  final String genre;
  final bool selected;
  final VoidCallback onSelected;

  const ChipFilter({
    super.key,
    required this.genre,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(genre.isEmpty ? 'Semua' : genre),
        selected: selected,
        onSelected: (_) => onSelected(),
        selectedColor: const Color(0xFFE88BAA),
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: selected
              ? Colors.white
              : const Color(0xFFD982A3),
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide(
          color: selected
              ? const Color(0xFFE88BAA)
              : const Color(0xFFF4B6C8),
        ),
      ),
    );
  }
}

