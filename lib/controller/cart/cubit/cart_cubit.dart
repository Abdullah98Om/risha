import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/controller/cart/cubit/cart_state.dart';
import 'package:risha/model/product/product_model.dart';
import 'package:risha/servicies/cart_services.dart';
import 'package:risha/servicies/product_services.dart';
import '../../../model/local/cart/cart_item_model.dart';
import '../../../model/logo_design/logo_item.dart';

class CartCubit extends Cubit<CartState> {
  CartServices cartServices;
  ProductService productService;
  CartCubit(this.cartServices, this.productService)
      : super(CartInitialState()) {
    loadCart();
  }
  Map<String, CartItemModel> get itemsMap {
    if (state is CartLoadedState) {
      return {
        for (var item in (state as CartLoadedState).items) item.productId: item
      };
    }
    return {};
  }

  int getCartPrice(List<CartItemModel> items) {
    int sum = 0;
    for (var itm in items) {
      sum += itm.price;
    }
    return sum;
  }

  Future<void> loadCart() async {
    try {
      emit(CartLoadingState());
      final data = await cartServices.getAllCartItems();

      final items = data
          .map((item) => CartItemModel.fromMap(item))
          .toList()
          .reversed
          .toList();
      final int priceCart = items.isEmpty ? 0 : getCartPrice(items);

      emit(CartLoadedState(items, priceCart, null));
      items.isNotEmpty ? getAllItemLogos() : null;
    } catch (e) {
      emit(const CartErrorState("فشل تحميل السلة"));
    }
  }

  // List selectedLogos = [];
  // int? selectedCartItem;
  getAllItemLogos() async {
    if (state is CartLoadedState) {
      CartLoadedState currentState = state as CartLoadedState;
      List<CartItemModel> newItems = [];

      for (CartItemModel i in currentState.items) {
        CartItemModel currentItem = i.copyWith();
        List<LogoItemModel> lis =
            await cartServices.getAllItemLogos(currentItem.id);

        newItems.add(currentItem.copyWith(iconImages: lis));
      }

      emit(CartLoadedState(newItems, currentState.cartPrice, null));
      getProductsForCardItems(newItems);
    }
  }

  selecteItemCart(int index) {
    CartLoadedState currentState = state as CartLoadedState;
    emit(CartLoadedState(currentState.items, currentState.cartPrice, index));
  }

  /////////
  Future<CartItemModel?> getCartItemForProduct(ProductModel product) async {
    final itm = await cartServices.getCartItemForProduct(product.id);
    CartItemModel? newItem;
    if (itm != null) {
      newItem = itm.copyWith(product: product);
    }
    return newItem;
  }

  getProductsForCardItems(List<CartItemModel> items) async {
    CartLoadedState currentState = state as CartLoadedState;
    final response = await productService.getProductsByIds(items);

    response.fold((onLeft) {
      emit(CartErrorState(onLeft.message));
    }, (onRight) {
      emit(CartLoadedState([...onRight], currentState.cartPrice, null));
    });
  }

  Future<void> addItem(
    context, {
    required ProductModel product,
    required int count,
    required List<File> designImages,
    required List<LogoItemModel> iconImages,
  }) async {
    await cartServices.addToCart(
        productID: product.id,
        count: count,
        designImages: designImages,
        iconImages: iconImages,
        price: product.priceItem(count));
    Navigator.pop(context);
    loadCart();
  }

  Future<void> removeItem(int cartID) async {
    await cartServices.removeCartItem(cartID);
    await loadCart();
  }

  Future<void> clearCart() async {
    await cartServices.clearCart();
    await loadCart();
  }

  Future<void> updateCount(CartItemModel item, bool increment) async {
    if (item.count == 1 && !increment) {
      removeItem(item.id);
    } else {
      int count = increment ? item.count + 1 : item.count - 1;
      int price = item.product!.priceItem(count);
      final newItm = item.copyWith(count: count, price: price);

      cartServices.updateItemCount(newItm);
      // تحديث الحالة الحالية
      if (state is CartLoadedState) {
        final currentState = state as CartLoadedState;
        final updatedItems = currentState.items.map((e) {
          return e.id == newItm.id ? newItm : e;
        }).toList();

        final updatedPrice = getCartPrice(updatedItems);

        emit(CartLoadedState(
            updatedItems, updatedPrice, currentState.selectedCartItem));
      }
    }
  }
}
