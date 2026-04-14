import 'package:flutter/material.dart';
import '../model/product_model.dart';
import '../services/api_service.dart';
import '../services/local_storage.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  final LocalStorage _storage = LocalStorage();

  List<Product> _products = [];
  List<Product> _filtered = [];
  List<String> _favorites = [];

  bool isLoading = false;
  String error = "";

  List<Product> get products => _filtered;

  Future<void> init() async {
    await fetchProducts();
    await loadFavorites();
  }

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      _products = await _api.fetchProducts();
      _filtered = _products;
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    if (query.isEmpty) {
      _filtered = _products;
    } else {
      _filtered = _products.where((p) {
        return p.title.toLowerCase().contains(query.toLowerCase()) ||
            p.category.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    _favorites = await _storage.getFavorites();
    notifyListeners();
  }

  bool isFavorite(int id) => _favorites.contains(id.toString());

  Future<void> toggleFavorite(int id) async {
    await _storage.toggleFavorite(id);
    await loadFavorites();
  }
}