import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../model/section_model.dart';
import '../../../servicies/product_services.dart';
import '../../product/cubit/products_section_cubit.dart';

part 'section_state.dart';

class SectionCubit extends Cubit<SectionState> {
  SectionCubit(this.productService) : super(SectionInitialState()) {
    getSections();
  }
  ProductService productService;
  int chunkSize = 4; // تجميع الاقسام كل مجموعه تحتوي على 4 اقسام
  getSections() {
    List<List<SectionModel>> sections = [];
    List<SectionModel> allSections = [];
    productService.getSections().then((lis) {
      if (lis.isNotEmpty) {
        allSections.addAll(lis);
        if (lis.length <= 4) {
          sections.add(lis);
        } else {
          for (var i = 0; i < lis.length; i += chunkSize) {
            int end = (i + chunkSize < lis.length) ? i + chunkSize : lis.length;
            sections.add(lis.sublist(i, end));
          }
        }
        emit(SectionLoadedState(allSections, sections, 0, allSections.first));
      } else {
        emit(SectionEmptyState());
      }
    });
  }

  // int currentPage = 0;
  chanePage(int value) {
    if (state is SectionLoadedState) {
      final currentState = state as SectionLoadedState;

      emit(SectionLoadedState(currentState.allSections, currentState.sections,
          value, currentState.selectSection));
    }
  }

  selectSection(BuildContext context, SectionModel selectedSection) {
    if (state is SectionLoadedState) {
      final currentState = state as SectionLoadedState;
      emit(SectionLoadedState(currentState.allSections, currentState.sections,
          currentState.currentPage, selectedSection));

      context
          .read<ProductsSectionCubit>()
          .fetchProduct(isRefresh: true, selectedSection: selectedSection);
    }
  }

  // bool hasMore = true;
  // bool isLoading = false;
  // int currentPage = 1;
  // int? nextPage;
  // int? previousPage;
  // int pagesCount = 0;
  // int productsCount = 0;
  // // int productsCountInOnePage = 0;
  // refreshData() {
  //   hasMore = true;
  //   currentPage = 1;
  //   nextPage = null;
  //   pagesCount = 0;
  //   productsCount = 0;
  // }

  // void getSelectedProducts({bool isRefresh = false}) async {
  //   if (state is SectionLoadedState) {
  //     final currentState = state as SectionLoadedState;

  //     bool hasMore = this.hasMore;
  //     if (isRefresh) {
  //       refreshData();
  //       currentState.selectedProducts.clear();
  //     }
  //     if (isLoading || !hasMore) return;
  //     List<ProductModel> selectedProducts = [...currentState.selectedProducts];

  //     try {
  //       final lis = await productService.getProducts(
  //           currentPage, currentState.selectSection);

  //       if (lis.isNotEmpty) {
  //         List<ProductModel> prods = lis[0] as List<ProductModel>;
  //         int pagesCount = lis[1];
  //         int? productsCount = lis[2] ?? 0;
  //         int? nextPage = lis[3];
  //         // int? previousPage = lis[4];

  //         selectedProducts.addAll(prods);

  //         if (nextPage != null) {
  //           currentPage = nextPage;
  //         }

  //         hasMore = nextPage != null;

  //         this.pagesCount = pagesCount;
  //         this.productsCount = productsCount!;
  //         this.nextPage = nextPage;
  //         previousPage = previousPage;
  //         this.hasMore = hasMore;

  //         emit(SectionLoadedState(
  //             currentState.allSections,
  //             currentState.sections,
  //             currentState.currentPage,
  //             currentState.selectSection,
  //             selectedProducts));
  //       }
  //       // else {
  //       //   emit(ProductEmptyState());
  //       // }
  //     } catch (_) {
  //       emit(SectionEmptyState());
  //     }
  //   }

  // }
}
