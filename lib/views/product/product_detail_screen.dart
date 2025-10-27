import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/product_model.dart';
import '../../logic/controllers/cart_controller.dart';
import '../../logic/controllers/favorite_controller.dart';

class ProductDetailScreen extends StatelessWidget {
  ProductDetailScreen({super.key});

  final Product product = Get.arguments as Product;
  final CartController cartCtrl = Get.find<CartController>();
  final FavoriteController favoriteCtrl = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(favoriteCtrl.isFavorite(product.id) ? Icons.favorite : Icons.favorite_border,
                color: favoriteCtrl.isFavorite(product.id) ? Colors.red : Colors.grey),
            onPressed: () => favoriteCtrl.toggleFavorite(product.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.imageUrl, height: 300, width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(product.brand, style: TextStyle(color: Colors.grey[600], fontSize: 16)),
            const SizedBox(height: 16),
            Text('Rp${product.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => cartCtrl.addToCart(product),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300], foregroundColor: Colors.black),
                    child: const Text('Add to Cart'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      cartCtrl.addToCart(product);
                      Get.toNamed('/cart');
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                    child: const Text('Buy Now'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}