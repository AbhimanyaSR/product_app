import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:getx_demo/binding/cart_binding.dart';
import 'package:getx_demo/binding/product_binding.dart';
import 'package:getx_demo/routes/app-routes.dart';
import 'package:getx_demo/view/cart_view.dart';
import 'package:getx_demo/view/checkout_view.dart';
import 'package:getx_demo/view/product_detail_model.dart';
import 'package:getx_demo/view/products_view.dart';

class AppPage {
  static final routes = [
    GetPage(
      name: Routes.PRODUCT,
      page: () => ProductsView(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: Routes.PRODUCT_DETAILS,
      page: () => ProductDetailModel(),
      binding: CartBinding(),
    ),
    GetPage(name: Routes.CART, page: () => CartView()),
    GetPage(name: Routes.CHECKOUT, page: () => CheckoutView()),
  ];
}
