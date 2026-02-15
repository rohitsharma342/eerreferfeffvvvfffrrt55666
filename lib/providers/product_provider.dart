import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/static_data.dart';

class ProductProvider with ChangeNotifier {
  String _searchQuery = '';
  String _selectedCategory = 'All';
  List<ProductModel> _filteredProducts = [];

  ProductProvider() {
    _filteredProducts = StaticData.products;
  }

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  List<ProductModel> get products => _filteredProducts;
  List<ProductModel> get trendingProducts => StaticData.trendingProducts;

  void setSearchQuery(String query) {
    _searchQuery = query.replaceAll(RegExp(r'[<>"\';]'), '');
    _applyFilters();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void _applyFilters() {
    List<ProductModel> result = StaticData.products;
    
    if (_selectedCategory != 'All') {
      result = result.where((p) => p.category == _selectedCategory).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      result = result.where((p) =>
        p.name.toLowerCase().contains(query) ||
        p.description.toLowerCase().contains(query)
      ).toList();
    }
    
    _filteredProducts = result;
    notifyListeners();
  }

  ProductModel? getProductById(String id) {
    return StaticData.products.where((p) => p.id == id).firstOrNull;
  }
}