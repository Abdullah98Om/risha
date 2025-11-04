class CountryModel {
  final String name;
  final int price, id;

  CountryModel({required this.id, required this.name, required this.price});

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'],
      name: json['name'],
      price: int.tryParse(json['price']) ?? 0,
    );
  }
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
      };
}
