import 'package:get/get.dart';
import 'package:getx_demo/controllers/product_con.dart';
import 'package:getx_demo/services/product_service.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    // First register ProductService
    Get.lazyPut<ProductService>(() => ProductService());

    // Then register ProductCon, injecting ProductService
    Get.lazyPut<ProductCon>(
      () => ProductCon(productService: Get.find<ProductService>()),
    );
  }
}
