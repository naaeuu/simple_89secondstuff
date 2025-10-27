import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/product_model.dart';
import '../../logic/controllers/product_controller.dart';
import '../../core/widgets/product_card_widget.dart';
class CategoryListScreen extends StatelessWidget {
  CategoryListScreen({super.key});

  final ProductController productCtrl = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    final categoryName = Get.arguments as String?;
    final products = categoryName != null
        ? productCtrl.getProductsByCategory(categoryName)
        : productCtrl.products;

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName ?? 'All Products'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductCardWidget(product: products[index]);
        },
      ),
    );
  }
}