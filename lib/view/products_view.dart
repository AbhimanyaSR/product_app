import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_demo/controllers/product_con.dart';
import 'package:getx_demo/routes/app-routes.dart';
import 'package:getx_demo/services/theme_service.dart';

class ProductsView extends StatelessWidget {
  final ProductCon productCon = Get.find<ProductCon>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        title: Text(
          'product_list'.tr,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          IconButton(
            onPressed: () {
              var currentLang = Get.locale?.languageCode ?? 'en';
              log("Current Language is: $currentLang");
              if (currentLang == 'en') {
                Get.updateLocale(const Locale('ml'));
                log("Switching to Malayalam");
              } else {
                Get.updateLocale(const Locale('en'));
                log("Switching to English");
              }
            },
            icon: const Icon(Icons.language),
          ),
          IconButton(
            onPressed: () {
              ThemeService().switchTheme();
            },
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: Obx(() {
        if (productCon.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (productCon.productsList.isEmpty) {
          return const Center(
            child: Text(
              'No products available',
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: productCon.productsList.length,
            itemBuilder: (context, index) {
              final product = productCon.productsList[index];
              return GestureDetector(
                onTap: () {
                  log("message: ${product.title}");
                  Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Image
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8.0),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          child: Hero(
                            tag: 'image_${product.title}',
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: product.image.isNotEmpty
                                  ? Image.network(
                                      product.image,
                                      fit: BoxFit.contain,
                                    )
                                  : const Icon(
                                      Icons.shopping_bag_outlined,
                                      size: 50,
                                      color: Colors.grey,
                                    ),
                            ),
                          ),
                        ),
                      ),
                      // Product Details
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
