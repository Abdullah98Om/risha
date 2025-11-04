import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../model/product/product_model.dart';
import '../../../../servicies/product_services.dart';

part 'products_star_state.dart';

class ProductsStarCubit extends Cubit<ProductsStarState> {
  final ProductService _productService;

  ProductsStarCubit(this._productService) : super(ProductsStarInitial()) {
    fetchProductStar();
  }

  fetchProductStar() async {
    List<ProductModel> response = [];
    response = await _productService.getProductsStar();
    if (response.isNotEmpty) {
      emit(ProductsStarLoadedState(starProducts: response));
    } else {
      emit(const ProductsStarEmptyState());
    }
  }
}
