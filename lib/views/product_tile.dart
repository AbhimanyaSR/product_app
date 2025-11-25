import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_con.dart';
import '../models/product_model.dart';

class ProductTile extends StatelessWidget {
  final ProductModel product;
  const ProductTile({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
          if (product == null)
            return; 
          final cart = Get.isRegistered<CartCon>()
              ? Get.find<CartCon>()
              : Get.put(CartCon());
          cart.addToCart(product);
        },
        child: Column(
          children: [
            Text(product.title ?? ''),
            Text('\$${product.price ?? 0.0}'),
          ],
        ),
      ),
    );
  }
}
