import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../logic/controllers/favorite_controller.dart';
import '../../logic/controllers/product_controller.dart';
import '../../views/home/home_screen.dart';
import '../../core/widgets/product_card_widget.dart';

class FavoritesScreen extends StatelessWidget {
  FavoritesScreen({super.key});

  final FavoriteController favoriteCtrl = Get.find<FavoriteController>();
  final ProductController productCtrl = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    final favoriteProducts = productCtrl.products.where((p) => favoriteCtrl.isFavorite(p.id)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: favoriteProducts.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_border, size: 80),
                  const SizedBox(height: 16),
                  const Text('No favorites yet'),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => Get.back(), child: const Text('Browse Products')),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: favoriteProducts.length,
              itemBuilder: (context, index) {
                return ProductCardWidget(product: favoriteProducts[index]);
              },
            ),
    );
  }
}