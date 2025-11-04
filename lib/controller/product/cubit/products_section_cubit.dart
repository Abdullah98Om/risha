import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/model/product/product_model.dart';
import 'package:risha/model/section_model.dart';

import '../../../servicies/product_services.dart';

part 'products_section_state.dart';

class ProductsSectionCubit extends Cubit<ProductsSectionState> {
  final ProductService _productService;

  ProductsSectionCubit(this._productService)
      : super(const ProductsSectionInitialState());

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

  Future<void> fetchProduct({
    bool isRefresh = false,
    SectionModel? selectedSection,
  }) async {
    if (isRefresh) {
      refreshData();
      emit(const ProductsSectionInitialState());
    }

    if (isLoading || !hasMore) return;

    isLoading = true;

    try {
      final response =
          await _productService.getProducts(currentPage, selectedSection, null);

      if (response.isNotEmpty &&
          response[0] is List<ProductModel> &&
          response.length >= 4) {
        final List<ProductModel> newProducts =
            response[0] as List<ProductModel>;
        pagesCount = response[1] ?? 0;
        productsCount = response[2] ?? 0;
        nextPage = response[3];
        previousPage = response.length > 4 ? response[4] : null;

        List<ProductModel> products = [];
        if (state is ProductsSectionLoadedState && !isRefresh) {
          final currentState = state as ProductsSectionLoadedState;
          products = [...currentState.products];
        }

        products.addAll(newProducts);

        hasMore = nextPage != null;
        if (nextPage != null) {
          currentPage = nextPage!;
        }

        emit(ProductsSectionLoadedState(
          products: products,
          productsCount: productsCount,
        ));
      } else {
        emit(const ProductsSectionEmptyState());
      }
    } catch (e) {
      emit(const ProductsSectionErrorState(
          message: "حدثت مشكلة أثناء تحميل المنتجات"));
    } finally {
      isLoading = false;
    }
  }
}
