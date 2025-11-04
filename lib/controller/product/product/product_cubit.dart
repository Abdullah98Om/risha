import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/model/product/product_model.dart';

import '../../../servicies/product_services.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductService _productService;

  ProductCubit(this._productService) : super(ProductInitialState()) {
    fetchProduct();
  }

  bool hasMore = true;
  bool isLoading = false;
  int currentPage = 1;
  int? nextPage;
  int? previousPage;
  int pagesCount = 0;
  int productsCount = 0;

  void refreshData() {
    hasMore = true;
    isLoading = false;
    currentPage = 1;
    nextPage = null;
    previousPage = null;
    pagesCount = 0;
    productsCount = 0;
  }

  Future<void> fetchProduct({bool isRefresh = false}) async {
    if (isRefresh) {
      refreshData();
      emit(ProductInitialState());
    }

    if (isLoading || !hasMore) return;
    isLoading = true;

    try {
      final results = await Future.wait([
        _productService.getProducts(currentPage, null, null),
      ]);
      final response = results[0];

      if (response.isNotEmpty &&
          response[0] is List<ProductModel> &&
          response.length >= 4) {
        List<ProductModel> newProducts = response[0] as List<ProductModel>;

        // لمنع تكرار المنتجات، تأكد أن المنتجات الجديدة ليست موجودة مسبقاً
        final existingProducts = state is ProductLoadedState
            ? (state as ProductLoadedState).products
            : [];

        final List<ProductModel> allProducts = [...existingProducts];

        for (var product in newProducts) {
          if (!allProducts.any((p) => p.id == product.id)) {
            allProducts.add(product);
          }
        }

        pagesCount = response[1];
        productsCount = response[2] ?? 0;
        nextPage = response[3];
        previousPage = response.length > 4 ? response[4] : null;

        hasMore = nextPage != null;
        if (nextPage != null) currentPage = nextPage!;

        emit(ProductLoadedState(
            products: allProducts, productsCount: productsCount));
      } else {
        emit(ProductEmptyState());
      }
    } catch (e) {
      emit(ProductErrorState(message: "حدثت مشكلة"));
    } finally {
      isLoading = false;
    }
  }
}
