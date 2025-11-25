import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_demo/models/product_model.dart';

class CartService extends GetxService {
  final cartItems = <ProductModel>[].obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    List? storedCart = storage.read<List>('cartItems');
    if (storedCart != null) {
      cartItems.assignAll(
        storedCart.map((e) => ProductModel.fromjson(e)).toList(),
      );
    }
    ever(cartItems, (_) {
      storage.write('cartIteams', cartItems.map((e) => e.toJson()).toList());
    });
  }

  //  final cartItems = <ProductModel>[].obs;
  final totalAmount = 0.0.obs;

  // accept non-null ProductModel (price now required)
  void addToCart(ProductModel product) {
    cartItems.add(product);
    _updateTotal();
  }

  void removeFromCart(ProductModel product) {
    cartItems.remove(product);
    _updateTotal();
  }

  void _updateTotal() {
    totalAmount.value = cartItems.fold<double>(
      0.0,
      (sum, item) => sum + (item.price ?? 0.0),
    );
  }

  // @override
  // void onInit() {
  //   super.onInit();
  //   _updateTotal();
  // }
}
