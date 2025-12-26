import 'package:flutter/material.dart';

class CardIngredient extends StatelessWidget {
  const CardIngredient({
    super.key,
    required this.label,
    required this.onSelected,
    required this.selected,
  });

  final String label;
  final Function(bool) onSelected;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: InputChip(
        label: Text(label),
        selected: selected,
        onSelected: onSelected,
      ),
    );
  }
}
