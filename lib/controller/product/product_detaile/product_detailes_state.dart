part of 'product_detailes_cubit.dart';

sealed class ProductDetailesState extends Equatable {
  const ProductDetailesState();

  @override
  List<Object> get props => [];
}

final class ProductDetailesInitial extends ProductDetailesState {
  final ProductModel product;
  final List sizeOptions;
  final List typeOptions;
  final List colorsOptions;
  final OptionProductModel? selectedColor, selectedType, selectedsize;
  const ProductDetailesInitial(
      {required this.product,
      required this.sizeOptions,
      required this.colorsOptions,
      required this.typeOptions,
      required this.selectedColor,
      required this.selectedType,
      required this.selectedsize});

  @override
  List<Object> get props => [
        product,
        sizeOptions,
        colorsOptions,
        typeOptions,
        // selectedColor,
        // selectedType,
        // selectedsize
      ];
}

final class EmptyProductDetailes extends ProductDetailesState {
  const EmptyProductDetailes();

  @override
  List<Object> get props => [];
}
