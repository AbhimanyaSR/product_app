import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_demo/controllers/cart_con.dart';
import 'package:getx_demo/models/product_model.dart';
import 'package:getx_demo/routes/app-routes.dart';

class ProductDetailModel extends StatelessWidget {
  final CartCon cartCon = Get.find<CartCon>();

  @override
  Widget build(BuildContext context) {
    final ProductModel? product = Get.arguments;
    final theme = Theme.of(context);

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(
          child: Text('Product details not found. Please try again.'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: CircleAvatar(
            backgroundColor: theme.cardColor.withOpacity(0.8),
            child: Icon(Icons.arrow_back, color: theme.iconTheme.color),
          ),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundColor: theme.cardColor.withOpacity(0.8),
              child: Stack(
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    color: theme.iconTheme.color,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Obx(() {
                      if (cartCon.cartItems.isEmpty)
                        return const SizedBox.shrink();
                      return Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.redAccent,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${cartCon.cartItems.length}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
            onPressed: () {
              Get.toNamed(Routes.CART);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Top Image Area
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(color: Colors.white),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Hero(
                    tag: 'image_${product.title}',
                    child: product.image.isNotEmpty
                        ? Image.network(product.image, fit: BoxFit.contain)
                        : const Icon(
                            Icons.shopping_bag,
                            size: 150,
                            color: Colors.grey,
                          ),
                  ),
                ),
              ),
            ),
          ),

          // Bottom Details Area
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    offset: const Offset(0, -5),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: theme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Details",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: theme.textTheme.bodyLarge?.color?.withOpacity(
                          0.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          "This is a premium product with exceptional quality. Perfect for your daily needs, featuring a modern design and durable materials. Experience the perfect blend of style and functionality.",
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: theme.textTheme.bodyMedium?.color
                                ?.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Add to Cart Button
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 5,
                          shadowColor: theme.primaryColor.withOpacity(0.5),
                        ),
                        onPressed: () {
                          cartCon.addToCart(product);
                          Get.snackbar(
                            'Success',
                            '${product.title} added to cart',
                            snackPosition: SnackPosition.TOP,
                            duration: const Duration(seconds: 2),
                            backgroundColor: Colors.black87,
                            colorText: Colors.white,
                            borderRadius: 15,
                            margin: const EdgeInsets.all(15),
                            icon: const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            ),
                          );
                        },
                        child: const Text(
                          'Add to Cart',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
