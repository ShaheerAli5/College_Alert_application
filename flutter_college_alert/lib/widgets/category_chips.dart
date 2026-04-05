import 'package:flutter/material.dart';

class CategoryChips extends StatelessWidget {
  final List<String> categories;
  final String selected;
  final ValueChanged<String> onSelected;

  const CategoryChips(
      {Key? key,
      required this.categories,
      required this.selected,
      required this.onSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((c) {
          final isSelected = c == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(c),
              selected: isSelected,
              onSelected: (_) => onSelected(c),
              selectedColor:
                  Theme.of(context).colorScheme.primary.withOpacity(0.12),
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
          );
        }).toList(),
      ),
    );
  }
}
