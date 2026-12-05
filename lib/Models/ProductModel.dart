class Productmodel {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  num? quantity;

  Productmodel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    this.quantity,
  });

  factory Productmodel.fromJson(Map<String, dynamic> json) {
    return Productmodel(
      id: json['id'] ?? json["productId"],
      name: json['name'] ?? json["productName"],
      description: json['description'],
      price: json['price'],
      image: json['image'],
      quantity: json["quantity"] ?? 1,
    );
  }
}
