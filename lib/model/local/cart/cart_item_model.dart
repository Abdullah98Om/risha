import 'package:equatable/equatable.dart';
import 'package:risha/model/logo_design/logo_item.dart';

import '../../product/product_model.dart';

class CartItemModel extends Equatable {
  final int id;
  final String productId;
  final ProductModel? product;
  final int count, price;
  final List<String> designImages;
  final List<LogoItemModel> iconImages;

  const CartItemModel(
      {required this.productId,
      required this.count,
      required this.designImages,
      required this.iconImages,
      required this.price,
      this.product,
      required this.id});
  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
        id: map["id"],
        productId: map['productID'].toString(),
        count: map['count'],
        designImages: map["designImages"] != ""
            ? map['designImages'].toString().split(',')
            : [],
        iconImages: map['iconImages'] ?? [],
        price: map["price"],
        product: map["product"] != null
            ? ProductModel.fromJson(map["product"])
            : null);
  }

  CartItemModel copyWith({
    String? productId,
    int? count,
    int? id,
    int? price,
    ProductModel? product,
    List<String>? designImages,
    List<LogoItemModel>? iconImages,
  }) {
    return CartItemModel(
        productId: productId ?? this.productId,
        count: count ?? this.count,
        designImages: designImages ?? this.designImages,
        iconImages: iconImages ?? this.iconImages,
        price: price ?? this.price,
        product: product ?? this.product,
        id: id ?? this.id);
  }

  Map toJson() {
    return {
      "productId": productId,
      "count": count,
      "designImages": designImages,
      "iconImages": iconImages,
      "price": price,
      "id": id
    };
  }

  @override
  List<Object?> get props =>
      [id, productId, count, designImages, iconImages, price, product];
}
