// create_design_state.dart

import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:risha/model/product/product_model.dart';

import '../../../model/logo_design/logo_item.dart';
import '../../../model/product/product_image_model.dart';
import '../../../model/product/product_logo_option_model.dart';

class DesignerState extends Equatable {
  final ProductModel? productSelected;
  final List<ProductLogoOptionModel> sizeLogoOptions;
  final ProductLogoOptionModel? selectedLogoSize;
//////////////////////
  final List<ProductLogoOptionModel> typeLogoOptions;
  final ProductLogoOptionModel? selectedLogoType;
  //////////////
  final ProductImage? mainImage;
  final bool saveLoader;
  final List<LogoItemModel> logos;
  final List<File> designes;
  final int? chooselogo;
  final File? logoImage;

  const DesignerState(
      {this.productSelected,
      this.sizeLogoOptions = const [],
      this.selectedLogoSize,
      this.typeLogoOptions = const [],
      this.selectedLogoType,
      this.mainImage,
      this.saveLoader = false,
      this.logos = const [],
      this.chooselogo,
      this.logoImage,
      this.designes = const []});

  DesignerState copyWith(
      {ProductModel? productSelected,
      List<ProductLogoOptionModel>? sizeLogoOptions,
      ProductLogoOptionModel? selectedLogoSize,
      List<ProductLogoOptionModel>? typeLogoOptions,
      ProductLogoOptionModel? selectedLogoType,
      ProductImage? mainImage,
      bool? saveLoader,
      List<LogoItemModel>? logos,
      List<File>? designes,
      int? chooselogo,
      File? logoImage}) {
    return DesignerState(
        productSelected: productSelected ?? this.productSelected,
        sizeLogoOptions: sizeLogoOptions ?? this.sizeLogoOptions,
        selectedLogoSize: selectedLogoSize ?? this.selectedLogoSize,
        typeLogoOptions: typeLogoOptions ?? this.typeLogoOptions,
        selectedLogoType: selectedLogoType ?? this.selectedLogoType,
        mainImage: mainImage ?? this.mainImage,
        saveLoader: saveLoader ?? this.saveLoader,
        logos: logos ?? this.logos,
        chooselogo: chooselogo ?? this.chooselogo,
        logoImage: logoImage ?? this.logoImage,
        designes: designes ?? this.designes);
  }

  @override
  List<Object?> get props => [
        productSelected,
        sizeLogoOptions,
        selectedLogoSize,
        typeLogoOptions,
        selectedLogoType,
        mainImage,
        saveLoader,
        logos,
        chooselogo,
        logoImage,
        designes
      ];
}
