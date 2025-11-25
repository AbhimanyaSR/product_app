import 'dart:convert';

import 'package:getx_demo/models/product_model.dart';
import 'package:http/http.dart' as http;

class ProductService {
  final String apiUrl = "https://fakestoreapi.com/products";

  Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data
          .map((productJson) => ProductModel.fromjson(productJson))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

}
