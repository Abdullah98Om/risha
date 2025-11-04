import 'package:risha/model/product/product_logo_option_model.dart';

import 'option_product_model.dart';
import 'product_image_model.dart';
import '../section_model.dart';

class ProductModel {
  final int id;
  final SectionModel section;
  final List<ProductImage> images;
  final List<OptionProductModel> options;
  final List<ProductLogoOptionModel> logoOptions;
  final String name;
  final String description;

  final bool available, star;
  final int initPrice, price, discount;

  final DateTime createAt;

  ProductModel(
      {required this.id,
      required this.section,
      required this.images,
      required this.options,
      required this.name,
      required this.description,
      required this.price,
      required this.available,
      required this.initPrice,
      required this.discount,
      required this.createAt,
      required this.star,
      required this.logoOptions});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
        id: json['id'],
        section: SectionModel.fromJson(json['section']),
        images: (json['images'] as List)
            .map((e) => ProductImage.fromJson(e))
            .toList(),
        options: (json['options'] as List)
            .map((e) => OptionProductModel.fromJson(e))
            .toList(),
        logoOptions: (json['logoOptions'] as List)
            .map((e) => ProductLogoOptionModel.fromJson(e))
            .toList(),
        name: json['name'],
        description: json[
            'descrption'], // لاحظ أن الكلمة الأصلية تحتوي على خطأ إملائي (description)
        price: int.parse(json['price']),
        available: json['available'],
        initPrice: int.parse(json['initPrice']),
        discount: int.parse(json['dicount']),
        createAt: DateTime.parse(json['createAt']),
        star: json['star'] ?? false);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'section': section.toJson(),
      'images': images.map((e) => e.toJson()).toList(),
      'options': options.map((e) => e.toJson()).toList(),
      'name': name,
      'descrption':
          description, // الاحتفاظ بنفس الخطأ الإملائي لضمان التطابق مع API
      'price': price,
      'available': available,
      'initPrice': initPrice,
      'dicount': discount, // الاحتفاظ بنفس الخطأ الإملائي لضمان التطابق مع API
      'createAt': createAt.toIso8601String(),
      'star': star,
      'logoOptions': logoOptions.map((e) => e.toJson()).toList()
    };
  }

  int getPrice() {
    if (discount > 0) {
      return (price - discount);
    } else {
      return price;
    }
  }

  int priceItem(int count) {
    int pr = 0;
    pr = getPrice() * count;
    return pr;
  }
}
