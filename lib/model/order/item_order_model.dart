import 'package:risha/model/logo_design/design_model.dart';
import 'package:risha/model/logo_design/logo_model.dart';
import 'package:risha/model/product/product_model.dart';

class ItemOrderModel {
  final int id;
  final ProductModel product;
  final int price;
  final int quantity;
  final String createAt;
  final int order;
  final List<LogoModel> logos;
  final List<DesignModel> design;
  ItemOrderModel({
    required this.id,
    required this.product,
    required this.price,
    required this.quantity,
    required this.createAt,
    required this.order,
    required this.logos,
    required this.design,
  });
  factory ItemOrderModel.fromJson(Map<String, dynamic> json) {
    return ItemOrderModel(
      id: json['id'],
      product: ProductModel.fromJson(json['product']),
      price: int.tryParse(json['price']) ?? 0,
      quantity: json['quantity'],
      createAt: json['createAt'],
      order: json['order'],
      logos: (json['logos'] as List).map((e) => LogoModel.fromJson(e)).toList(),
      design:
          (json['design'] as List).map((d) => DesignModel.fromJson(d)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'product': product.toJson(),
        'price': price,
        'quantity': quantity,
        'createAt': createAt,
        'order': order,
        'logos': logos.map((e) => e.toJson()).toList(),
        'design': design.map((e) => e.toJson()).toList(),
      };
}
