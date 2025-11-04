import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../model/product/product_model.dart';
import '../../../../servicies/product_services.dart';

part 'product_search_state.dart';

class ProductSearchCubit extends Cubit<ProductSearchState> {
  final ProductService _productService;
  ProductSearchCubit(this._productService) : super(ProductSearchInitialState());
  final TextEditingController textEditingController = TextEditingController();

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
      emit(ProductSearchInitialState());
    }

    if (isLoading || !hasMore) return;
    isLoading = true;

    try {
      final results = await Future.wait([
        _productService.getProducts(
            currentPage, null, textEditingController.text),
      ]);
      final response = results[0];

      if (response.isNotEmpty &&
          response[0] is List<ProductModel> &&
          response.length >= 4) {
        List<ProductModel> newProducts = response[0] as List<ProductModel>;

        // لمنع تكرار المنتجات، تأكد أن المنتجات الجديدة ليست موجودة مسبقاً
        final existingProducts = state is ProductSearchDoneState
            ? (state as ProductSearchDoneState).products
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

        emit(ProductSearchDoneState(products: allProducts));
      } else {
        emit(ProductSearchEmptyState());
      }
    } catch (e) {
      emit(const ProductSearchErrorState(message: "حدثت مشكلة"));
    } finally {
      isLoading = false;
    }
  }
}
