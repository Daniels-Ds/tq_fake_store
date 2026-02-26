import 'package:flutter/material.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/repository/product_repository.dart';

class HomeState with ChangeNotifier {
  HomeState({required ProductRepository productRepository})
    : _productRepository = productRepository;

  final ProductRepository _productRepository;

  List<Product>? _products;
  bool _isLoading = false;

  List<Product>? get products => _products;

  bool get isLoading => _isLoading;

  Future<void> getProduct() async {
    _isLoading = true;
    notifyListeners();
    final data = await _productRepository.getProducts();
    _products = data as List<Product>?;
    _isLoading = false;
    notifyListeners();
  }
}
