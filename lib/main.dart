import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/constants/app_routes.dart';
import 'routes/app_pages.dart';
import 'logic/controllers/product_controller.dart';
import 'logic/controllers/cart_controller.dart';
import 'logic/controllers/favorite_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProductController());
    Get.put(CartController());
    Get.put(FavoriteController());

    return GetMaterialApp(
      title: '89secondstuff',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: Colors.grey[50]),
      initialRoute: Routes.HOME, // ✅ Routes diimpor
      getPages: AppPages.pages, // ✅ AppPages diimpor
    );
  }
}