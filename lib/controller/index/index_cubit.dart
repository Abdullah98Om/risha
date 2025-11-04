import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/core/utility/app_info.dart';
import 'package:risha/view/pages/home/home.dart';
import 'package:risha/view/pages/search_product.dart';
import 'package:risha/view/pages/sections_page.dart';

import '../../view/widgets/product/all_products_part.dart';

part 'index_state.dart';

class IndexCubit extends Cubit<IndexState> {
  final List<Widget> listWidgets = [
    const HomePage(),
    const SectionsPage(),
    // const MyFavorite(),
    const AllProducts(),
    const SearchProduct()
  ];
  final List<String> _listTitles = [appName, "الأقسام", "المنتجات", "البحث"];

  IndexCubit()
      : super(IndexChangePageState(
            selectedPage: 0, selectedTitle: "", selectedWidget: Container())) {
    setSelectionPage(0);
  }

  setSelectionPage(int v) {
    if (listWidgets.isNotEmpty &&
        _listTitles.isNotEmpty &&
        v > -1 &&
        v < listWidgets.length) {
      emit(IndexChangePageState(
          selectedPage: v,
          selectedTitle: _listTitles[v],
          selectedWidget: listWidgets[v]));
    }
  }
}
