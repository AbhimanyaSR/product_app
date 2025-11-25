import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_demo/controllers/cart_con.dart';
import 'package:getx_demo/routes/app-routes.dart';

class CartView extends StatelessWidget {
  final CartCon cartCon = Get.find<CartCon>();

  //const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    // final cartController = Get.find<CartCon>();
    return Scaffold(
      appBar: AppBar(title: Text('cart')),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => ListView.builder(
                itemCount: cartCon.cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartCon.cartItems[index];
                  return ListTile(
                    title: Text(item.title),
                    subtitle: Text('\$${item.price.toString()}'),
                    trailing: IconButton(
                      icon: Icon(Icons.remove_circle_outline),
                      onPressed: () {
                        Get.defaultDialog(
                          title: 'Remove Item',
                          middleText:
                              'Are you sure to remove ${item.title} item from cart',
                          textConfirm: "Yes",
                          textCancel: "No",
                          confirmTextColor: Colors.white,
                          onConfirm: () {
                            cartCon.removeFromCart(item);
                            Get.back();
                          },
                          onCancel: () {},
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
          Obx(
            () => Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Total: \$${cartCon.totalAmount.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  Get.toNamed(Routes.CHECKOUT);
                },
                child: Text('Processed to chechkout'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
