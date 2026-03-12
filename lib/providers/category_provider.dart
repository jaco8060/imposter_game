import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/category.dart';
import '../data/default_categories.dart';

class CategoryListNotifier extends StateNotifier<List<Category>> {
  CategoryListNotifier() : super(_initialCategories);

  static final _initialCategories = List<Category>.from(defaultCategories);

  void add(Category cat) {
    state = [...state, cat];
  }

  void removeAt(int index) {
    final list = [...state];
    list.removeAt(index);
    state = list;
  }

  void clear() => state = [];
}

final categoryListProvider =
    StateNotifierProvider<CategoryListNotifier, List<Category>>(
        (ref) => CategoryListNotifier());
