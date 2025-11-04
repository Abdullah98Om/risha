import 'dart:io';

import 'package:flutter/material.dart';

import '../product/product_logo_option_model.dart';

class LogoItemModel {
  final File file;
  final ProductLogoOptionModel? size;
  final ProductLogoOptionModel? type;
  final Widget? widget;

  LogoItemModel({required this.file, this.size, this.type, this.widget});
  factory LogoItemModel.fromJson(Map<String, dynamic> json) {
    return LogoItemModel(
      file: File(json["path"]),
      size: ProductLogoOptionModel(
          id: json["size"], price: 0, name: "", type: ""),
      type: ProductLogoOptionModel(
          id: json['type'], price: 0, name: "", type: ""),
      // widget: int.parse(json['price'] ?? 0),
    );
  }
  LogoItemModel copyWith(
      {File? file,
      ProductLogoOptionModel? size,
      ProductLogoOptionModel? type,
      Widget? widget}) {
    return LogoItemModel(
      file: file ?? this.file,
      size: size ?? this.size,
      type: type ?? this.type,
      widget: widget ?? this.widget,
    );
  }
}
