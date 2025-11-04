import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/model/product/option_product_model.dart';

import '../../../model/product/product_model.dart';
import '../../../core/utility/enums.dart';

part 'product_detailes_state.dart';

class ProductDetailesCubit extends Cubit<ProductDetailesState> {
  // ProductCubit productCubit;
  ProductDetailesCubit(
      // this.productCubit
      )
      : super(const EmptyProductDetailes());

  initalData(ProductModel productSelected) {
    List sizeOptions = [];
    List typeOptions = [];
    List colorsOptions = [];

    for (var op in productSelected.options) {
      if (op.type == ProductOptions.type.name) {
        typeOptions.add(op);
      }
      if (op.type == ProductOptions.size.name) {
        sizeOptions.add(op);
      }
      if (op.type == ProductOptions.color.name) {
        colorsOptions.add(op);
      }
    }
    emit(ProductDetailesInitial(
      product: productSelected,
      sizeOptions: sizeOptions,
      colorsOptions: colorsOptions,
      typeOptions: typeOptions,
      selectedColor: colorsOptions.isNotEmpty ? colorsOptions.first : null,
      selectedType: typeOptions.isNotEmpty ? typeOptions.first : null,
      selectedsize: sizeOptions.isNotEmpty ? sizeOptions.first : null,
    ));
  }

  changeSelectedOption(int i, ProductOptions pos) {
    final current = state as ProductDetailesInitial;
    switch (pos) {
      case ProductOptions.color:
        emit(ProductDetailesInitial(
            product: current.product,
            sizeOptions: current.sizeOptions,
            colorsOptions: current.colorsOptions,
            typeOptions: current.typeOptions,
            selectedColor: current.colorsOptions[i],
            selectedType: current.selectedType,
            selectedsize: current.selectedsize));
        break;
      case ProductOptions.size:
        emit(ProductDetailesInitial(
            product: current.product,
            sizeOptions: current.sizeOptions,
            colorsOptions: current.colorsOptions,
            typeOptions: current.typeOptions,
            selectedsize: current.sizeOptions[i],
            selectedType: current.selectedType,
            selectedColor: current.selectedColor));
        break;
      case ProductOptions.type:
        emit(ProductDetailesInitial(
            product: current.product,
            sizeOptions: current.sizeOptions,
            colorsOptions: current.colorsOptions,
            typeOptions: current.typeOptions,
            selectedType: current.typeOptions[i],
            selectedColor: current.selectedColor,
            selectedsize: current.selectedsize));
        break;
      default:
    }
  }

  // createNewItemCart(List<LogoItemModel> logos) {}
}
