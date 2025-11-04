class ProductLogoOptionModel {
  final int id;
  final String name;
  final String type;
  final int price;

  ProductLogoOptionModel({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
  });

  factory ProductLogoOptionModel.fromJson(Map<String, dynamic> json) {
    return ProductLogoOptionModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      price: int.parse(json['price'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'type': type, 'price': price.toString()};
  }
}
