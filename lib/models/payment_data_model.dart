class PaymentData {
  final int amount;
  final String name;
  final String description;

  PaymentData({
    required this.amount,
    required this.name,
    required this.description,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(
      amount: json['amount'],
      name: json['name'],
      description: json['description'],
    );
  }
}
