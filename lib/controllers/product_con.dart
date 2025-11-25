import 'package:get/get.dart';
import 'package:getx_demo/models/product_model.dart';
import 'package:getx_demo/services/product_service.dart';

class ProductCon extends GetxController {
  var productsList = <ProductModel>[].obs;
  var errorMessage = ''.obs;
  var isLoading = true.obs;
  final ProductService productService;
  ProductCon({required this.productService});
  @override
  void onInit() {
    // products.addAll([
    //   ProductModel(title: "product 1", price: 99.99),
    //   ProductModel(title: "product 2", price: 88.99),
    //   ProductModel(title: "product 3", price: 77.99),
    // ]);
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      errorMessage("");
      var products = await productService.fetchProducts();
      productsList.assignAll(products);
    } catch (e) {
      errorMessage('Failed to fetch products');
    } finally {
      isLoading(false);
    }
  }
}
