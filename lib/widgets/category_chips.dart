import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/dummy_menu.dart';
import '../providers/menu_provider.dart';

/// Filter kategori (ListView horizontal).
class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MenuProvider>();
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: menuCategories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = menuCategories[i];
          final selected = provider.category == cat;
          return ChoiceChip(
            label: Text(cat),
            selected: selected,
            showCheckmark: false,
            selectedColor: scheme.primary,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              color: selected ? Colors.white : scheme.primary,
              fontWeight: FontWeight.w600,
            ),
            side: BorderSide(color: scheme.primary.withAlpha(60)),
            onSelected: (_) => provider.setCategory(cat),
          );
        },
      ),
    );
  }
}