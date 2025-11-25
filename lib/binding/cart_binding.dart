import 'package:get/get.dart';
import 'package:getx_demo/controllers/cart_con.dart';

class CartBinding extends Bindings {
  void dependencies() {
    Get.put(CartCon());
    Get.lazyPut<CartCon>(() => CartCon());
  }
}
