import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class RazorPayService {
  late Razorpay razorPay;

  RazorPayService() {
    razorPay = Razorpay();
    razorPay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentError);
    razorPay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccess);
    razorPay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWallet);
  }
  void openCheckout({
    required int amount,
    required String name,
    required String description,
    String contact = "8888888888",
    String email = "test@razorpay.com",
  }) {
    var options = {
      'key': 'rzp_live_ILgsfZCZoFIKMb',
      'amount': amount,
      'name': name,
      'description': description,
      'retry': {'enabled': true, 'max_count': 1},
      'send_sms_hash': true,
      'prefill': {'contact': contact, 'email': email},
      'external': {
        'wallets': ['paytm'],
      },
    };
    razorPay.open(options);
  }
  void handlePaymentSuccess(PaymentSuccessResponse response) {
    Get.snackbar(
      "Payment Success",
      "Payment ID: ${response.paymentId}",
      backgroundColor: Get.theme.primaryColor,
      colorText: Get.theme.canvasColor,
    );

    Get.offAllNamed('/product');
  }
  
  void handlePaymentError(PaymentFailureResponse response) {
    Get.snackbar(
      'Payment Failed',
      'Message:${response.message}',
      backgroundColor: Get.theme.colorScheme.error,
      colorText: Get.theme.canvasColor,
    );
  }

  void handleExternalWallet(ExternalWalletResponse response) {
    Get.snackbar('External Wallet', 'Wallet:${response.walletName}');
  }

  void dispose() {
    razorPay.clear();
  }
}
