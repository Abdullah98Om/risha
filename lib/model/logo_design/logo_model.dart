import '../product/product_logo_option_model.dart';

class LogoModel {
  final int id;
  final String image;
  final List<ProductLogoOptionModel> options;

  LogoModel({required this.id, required this.image, required this.options});

  factory LogoModel.fromJson(Map<String, dynamic> json) {
    return LogoModel(
      id: json['id'],
      image: json['image'],
      options: (json['options'] as List)
          .map((e) => ProductLogoOptionModel.fromJson(e))
          .toList(),
    );
  }
  Map<String, dynamic> toJson() => {
        'id': id,
        'image': image,
        'options': options.map((e) => e.toJson()).toList(),
      };
}
