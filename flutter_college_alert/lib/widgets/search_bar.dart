import 'package:flutter/material.dart';
import 'glass_card.dart';

class AppSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  const AppSearchBar({Key? key, this.onChanged, this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: const InputDecoration(border: InputBorder.none, hintText: 'Search events'),
            ),
          ),
        ],
      ),
    );
  }
}
