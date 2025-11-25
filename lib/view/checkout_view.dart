import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_demo/controllers/payment_controller.dart';
import 'package:getx_demo/services/razor_pay_service.dart';

class CheckoutView extends StatelessWidget {
  final PaymentController paymentCon = Get.put(PaymentController());

  CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    // Load payment data one time when screen opens
    paymentCon.loadPaymentData();

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Obx(() {
        if (paymentCon.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final payment = paymentCon.paymentData.value;
        if (payment == null) {
          return const Center(child: Text("No data found"));
        }

        return Column(
          children: [
            Text("Amount: ₹${payment.amount}"),
            Text("Name: ${payment.name}"),
            Text("Description: ${payment.description}"),

            ElevatedButton(
              onPressed: () {
                RazorPayService().openCheckout(
                  amount: payment.amount,
                  name: payment.name,
                  description: payment.description,
                );
              },
              child: const Text("Pay with Razorpay"),
            ),
          ],
        );
      }),
    );
  }
}
