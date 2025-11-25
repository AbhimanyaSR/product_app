import 'package:get/get.dart';
import 'package:getx_demo/models/product_model.dart';
import 'package:getx_demo/services/cart_service.dart';

class CartCon extends GetxController {
  final CartService cartService = Get.put<CartService>(CartService());

//final RazorPayService razorpayService = RazorPayService();

  List<ProductModel> get cartItems => cartService.cartItems;

  RxDouble get totalAmount => cartService.totalAmount;

  void addToCart(ProductModel product) {
    cartService.addToCart(product);
  }

  void removeFromCart(ProductModel product) {
    cartService.removeFromCart(product);
  }
}
