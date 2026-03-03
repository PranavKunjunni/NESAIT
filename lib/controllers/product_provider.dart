import 'package:flutter/material.dart';
import 'package:nesatest/models/product_model.dart';
import 'package:nesatest/services/product_services.dart';

class ProductProvider extends ChangeNotifier {
  final ProductServices _services = ProductServices();

  List<Product> products = [];
  Product? selectedProduct;
  bool isLoading = false;

  Future<void> loadProducts() async {
    isLoading = true;
    notifyListeners();
    products = await _services.fetchProducts();
    isLoading = false;
    notifyListeners();
  }

  Future<void> loadProductDetails(int id) async {
    isLoading = true;
    notifyListeners();
    selectedProduct = await _services.fetchProductId(id);
    isLoading = false;
    notifyListeners();
  }

  Future<void> updateProduct(
    int id,
    String title,
    double price,
    String description,
  ) async {
    isLoading = true;
    notifyListeners();
    selectedProduct = await _services.updateProduct(
      id,
      title,
      price,
      description,
    );
    isLoading = false;
    notifyListeners();
  }
}
