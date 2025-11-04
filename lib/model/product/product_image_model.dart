class ProductImage {
  final int id;
  final String image;
  final bool mainImage;

  ProductImage(
      {required this.id, required this.image, required this.mainImage});

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
        id: json['id'], image: json['image'], mainImage: json['mainImage']);
  }
  Map<String, dynamic> toJson() {
    return {'id': id, 'image': image, 'mainImage': mainImage};
  }
}
