import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/repository/product_repository.dart';

class HomeState with ChangeNotifier {
  HomeState({
    required ProductRepository productRepository,
    required SharedPreferences prefs,
  }) : _prefs = prefs,
       _productRepository = productRepository;

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  final SharedPreferences _prefs;

  final ProductRepository _productRepository;

  late bool onboardingCompleted;

  final List<Product> _products = [];
  final List<Product> _allProducts = [];
  List<Product> _cartProducts = [];
  int _currentPage = 0;
  static const int limit = 5;

  bool hasMore = true;
  bool _isLoading = false;
  int _selectedIndex = 0;

  String? _errorMessage;

  GlobalKey get listKey => _listKey;
  List<Product> get cartProducts => _cartProducts;
  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  int get selectedIndex => _selectedIndex;
  String? get errorMessage => _errorMessage;

  Future<void> init() async {
    onboardingCompleted = _prefs.getBool('onboardingCompleted') ?? true;
    _cartProducts = await getCartProducts();

    notifyListeners();
  }

  Future<void> getProduct() async {
    try {
      if (_isLoading || !hasMore) return;
      _isLoading = true;
      notifyListeners();

      if (_allProducts.isEmpty) {
        final data = await _productRepository.getProducts();
        _allProducts.addAll(data);
      }
      await Future.delayed(const Duration(seconds: 1));
      _nextLoad();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> setCartProduct(Product product) async {
    if (!cartProducts.contains(product)) {
      cartProducts.add(product);
      await _saveCart();
      notifyListeners();
    }

    await getProduct();
    notifyListeners();
  }

  Future<void> deleteCartProduct(int index) async {
    cartProducts.removeAt(index);
    await _saveCart();
    notifyListeners();
  }

  Future<void> refreshData() async {
    _products.clear();
    _allProducts.clear();
    _currentPage = 0;
    hasMore = true;
    _errorMessage = null;
    notifyListeners();

    await getProduct();
    notifyListeners();
  }

  Future<void> _saveCart() async {
    final jsonList = cartProducts.map((el) => jsonEncode(el.toJson())).toList();
    await _prefs.setStringList('fakeStoreCart', jsonList);
  }

  void tabNavBar(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setOnboardingCompleted(bool value) {
    _prefs.setBool('onboardingCompleted', value);
    onboardingCompleted = value;
    notifyListeners();
  }

  Future<List<Product>> getCartProducts() async {
    final jsonListCart = _prefs.getStringList('fakeStoreCart') ?? [];

    return jsonListCart.map((el) {
      final map = jsonDecode(el);
      return Product.fromJson(map);
    }).toList();
  }

  void _nextLoad() {
    final start = _currentPage * limit;
    final nextProduct = _allProducts.skip(start).take(limit).toList();

    if (nextProduct.isNotEmpty) {
      _products.addAll(nextProduct);
      _currentPage++;
      hasMore = nextProduct.length == limit;
    } else {
      hasMore = false;
    }
  }
}
