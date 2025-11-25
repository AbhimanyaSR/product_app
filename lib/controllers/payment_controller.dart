import 'dart:convert';

import 'package:get/get.dart';
import 'package:getx_demo/models/payment_data_model.dart';
import 'package:http/http.dart' as http;

class PaymentController extends GetxController {
  var paymentData = Rxn<PaymentData>();
  var isLoading = false.obs;

  Future<void> loadPaymentData() async {
    try {
      isLoading.value = true;

      final url = Uri.parse("https://yourapi.com/payment-data");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        paymentData.value = PaymentData.fromJson(jsonData);
      } else {
        Get.snackbar("Error", "Failed to load payment data");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
