class ProductModel {
  final String title;
  final double price;
  final String image;

  ProductModel({required this.title, required this.price, required this.image});

  factory ProductModel.fromjson(Map<String, dynamic> json) {
    return ProductModel(
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      image: (json['image'] ?? '') as String,
    );
  }
  Map<String, dynamic> toJson() {
    return {'title': title, 'price': price, 'image': image};
  }
}
