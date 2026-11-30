import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/menu_provider.dart';
import '../widgets/category_chips.dart';
import '../widgets/header_banner.dart';
import '../widgets/menu_card.dart';

/// Satu-satunya halaman utama (Single Screen).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MenuProvider>();
    final items = provider.filteredItems;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Column(
        children: [
          const HeaderBanner(),
          const SizedBox(height: 16),

          // Pencarian (interaktif)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: provider.setQuery,
              decoration: InputDecoration(
                hintText: 'Cari menu favoritmu...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Filter kategori (interaktif)
          const CategoryChips(),
          const SizedBox(height: 12),

          // Jumlah menu + filter favorit
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${items.length} menu tersedia',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                FilterChip(
                  label: Text('Favorit (${provider.favoriteCount})'),
                  avatar: Icon(Icons.favorite,
                      size: 16,
                      color:
                          provider.onlyFavorite ? Colors.white : Colors.red),
                  selected: provider.onlyFavorite,
                  showCheckmark: false,
                  selectedColor: scheme.primary,
                  labelStyle: TextStyle(
                      color: provider.onlyFavorite
                          ? Colors.white
                          : Colors.black87),
                  onSelected: (_) => provider.toggleOnlyFavorite(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Grid menu
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Menu tidak ditemukan 😕'))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemBuilder: (_, i) => MenuCard(item: items[i]),
                  ),
          ),
        ],
      ),
    );
  }
}