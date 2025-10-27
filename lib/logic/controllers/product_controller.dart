import 'package:get/get.dart';
import '../../data/models/product_model.dart';
import '../../data/models/category_model.dart';

class ProductController extends GetxController {
  final RxList<Product> _products = <Product>[].obs;
  final RxBool _isLoading = false.obs;

  List<Product> get products => _products;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    _isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      _products.assignAll(Product.dummyProducts);
      _isLoading.value = false;
    });
    super.onInit();
  }

  List<Product> getProductsByCategory(String categoryName) {
    return _products.where((p) => p.category == categoryName).toList();
  }
}