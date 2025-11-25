import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_demo/controllers/cart_con.dart';
import 'package:getx_demo/models/product_model.dart';

// class Product {
//   final String name;
//   final double price;

//   Product({required this.name, required this.price});
// }

class ProductDetailModel extends StatelessWidget {
  final CartCon cartCon = Get.find<CartCon>();
  //const ProductDetailModel({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final ProductModel product = Get.arguments;
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Details".tr),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Get.toNamed('/cart');
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("product.title", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text('\$${product?.price}', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                cartCon.addToCart(product);
                Get.snackbar(
                  'Added to cart',
                  '${product.title} added to cart',
                  snackPosition: SnackPosition.BOTTOM, //position of snackbar
                  duration: Duration(seconds: 2), //duration of snackbar
                  backgroundColor: Colors.black,
                  colorText: Colors.white,
                );
              },
              child: Text('Added to cart'),
            ),
          ],
        ),
      ),
    );
  }
}
