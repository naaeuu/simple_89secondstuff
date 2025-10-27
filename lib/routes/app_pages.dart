import 'package:get/get.dart';
import '../core/constants/app_routes.dart';
import '../views/home/home_screen.dart';
import '../views/categories/category_list_screen.dart';
import '../views/product/product_detail_screen.dart';
import '../views/cart/cart_screen.dart';
import '../views/favorites/favorites_screen.dart';
import '../views/profile/profile_screen.dart';

// ✅ Tidak perlu import Product/Category karena tidak pakai arguments di sini
class AppPages {
  static final pages = [
    GetPage(name: Routes.HOME, page: () => HomeScreen()),
    GetPage(name: Routes.CATEGORIES, page: () => CategoryListScreen()),
    GetPage(name: Routes.PRODUCT_DETAIL, page: () => ProductDetailScreen()),
    GetPage(name: Routes.CART, page: () => CartScreen()),
    GetPage(name: Routes.FAVORITES, page: () => FavoritesScreen()),
    GetPage(name: Routes.PROFILE, page: () => const ProfileScreen()),
  ];
}