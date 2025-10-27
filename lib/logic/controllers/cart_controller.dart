import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/product_model.dart';

class CartController extends GetxController {
  final RxList<Product> _cartItems = <Product>[].obs;

  List<Product> get cartItems => _cartItems;
  int get itemCount => _cartItems.length;
  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + item.price);

  void addToCart(Product product) {
    _cartItems.add(product);
    Get.snackbar("Added", "${product.name}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white);
  }

  void removeFromCart(Product product) {
    _cartItems.remove(product);
  }
}