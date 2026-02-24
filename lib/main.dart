import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_demo/routes/app-routes.dart';
import 'package:getx_demo/routes/app_page.dart';
import 'package:getx_demo/services/cart_service.dart';
import 'package:getx_demo/services/theme_service.dart';
import 'package:getx_demo/services/transilation.dart';

Future<void> main() async {
  await GetStorage.init();
  Get.put(CartService());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Products App',
      translations: AppTranslations(),
      locale: const Locale('en'),
      fallbackLocale: const Locale('en'),
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeService().theme,
      initialRoute: Routes.PRODUCT,
      getPages: AppPage.routes,
    );
  }
}
