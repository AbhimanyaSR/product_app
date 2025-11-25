import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_demo/controllers/product_con.dart';
import 'package:getx_demo/routes/app-routes.dart';
import 'package:getx_demo/services/theme_service.dart';

class ProductsView extends StatelessWidget {
  final ProductCon productCon = Get.find<ProductCon>();
  //const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    //final ProductCon controller = Get.put(ProductCon());

    return Scaffold(
      appBar: AppBar(
        title: Text("Product List 1".tr), //tr is Translations
        actions: [
          IconButton(
            onPressed: () {
              if (Get.locale == Locale('en', 'US')) {
                Get.updateLocale(Locale('es', 'US'));
              } else {
                Get.updateLocale(Locale('es', 'US'));
              }
            },
            icon: Icon(Icons.language),
          ),
          IconButton(
            onPressed: () {
              ThemeService().switchTheme();
            },
            icon: Icon(Icons.brightness_5),
          ),
        ],
      ),

      body: Obx(() {
        if (productCon.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: productCon.productsList.length,
          itemBuilder: (context, index) {
            final product = productCon.productsList[index];
            return ListTile(
              title: Text(product.title),
              subtitle: Text('\$${product.price.toString()}'),
              onTap: () {
                // Get.toNamed('/products-details', arguments: product);/
                log("message: ${product.title}");
                Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product);
                // Get.offNamed(
                //   Routes.PRODUCT_DETAILS,
                //   arguments: product,
                // ); //it will not go back
              },
            );
          },
        );
      }),
    );
  }
}
