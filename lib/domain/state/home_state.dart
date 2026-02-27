import 'package:flutter/material.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/repository/product_repository.dart';

class HomeState with ChangeNotifier {
  HomeState({required ProductRepository productRepository})
    : _productRepository = productRepository;

  final ProductRepository _productRepository;

  final scrollController = ScrollController();

  final List<Product> _products = [];
  final List<Product> _allProducts = [];
  int _currentPage = 0;
  static const int limit = 5;

  bool hasMore = true;
  bool _isLoading = false;
  int _selectedIndex = 0;

  List<Product>? get products => _products;
  bool get isLoading => _isLoading;
  int get selectedIndex => _selectedIndex;

  Future<void> getProduct() async {
    if (_isLoading || !hasMore) return;
    _isLoading = true;
    notifyListeners();

    try {
      if (_allProducts.isEmpty) {
        final data = await _productRepository.getProducts();
        _allProducts.addAll(data);
      }
      await Future.delayed(const Duration(seconds: 1));
      _nextLoad();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void TabNavBar(index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void _nextLoad() {
    final start = _currentPage * limit;
    final nextProduct = _allProducts.skip(start).take(limit).toList();

    if (nextProduct.isNotEmpty) {
      _products.addAll(nextProduct);
      _currentPage++;
      hasMore = nextProduct.length == limit;
      print('Page: $_currentPage, ${nextProduct.length}');
    } else {
      hasMore = false;
    }
  }

  void onScroll() {
    if (_isLoading || !hasMore) return;
    if (scrollController.position.extentAfter < 200) {
      getProduct();
    }
  }
}
