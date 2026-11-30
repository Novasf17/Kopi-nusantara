import 'package:flutter/foundation.dart';

import '../data/dummy_menu.dart';
import '../models/menu_item.dart';

/// State management (Provider): pencarian, filter kategori, dan favorit.
class MenuProvider extends ChangeNotifier {
  final List<MenuItem> _items = dummyMenu;
  final Set<int> _favoriteIds = {};

  String _query = '';
  String _category = 'Semua';
  bool _onlyFavorite = false;

  String get category => _category;
  bool get onlyFavorite => _onlyFavorite;
  int get favoriteCount => _favoriteIds.length;

  List<MenuItem> get filteredItems {
    return _items.where((item) {
      final matchQuery =
          item.name.toLowerCase().contains(_query.toLowerCase());
      final matchCategory = _category == 'Semua' || item.category == _category;
      final matchFavorite = !_onlyFavorite || _favoriteIds.contains(item.id);
      return matchQuery && matchCategory && matchFavorite;
    }).toList();
  }

  bool isFavorite(int id) => _favoriteIds.contains(id);

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void toggleOnlyFavorite() {
    _onlyFavorite = !_onlyFavorite;
    notifyListeners();
  }

  void toggleFavorite(int id) {
    if (!_favoriteIds.remove(id)) _favoriteIds.add(id);
    notifyListeners();
  }
}