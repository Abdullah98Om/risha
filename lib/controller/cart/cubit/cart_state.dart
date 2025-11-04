import 'package:equatable/equatable.dart';

import '../../../model/local/cart/cart_item_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitialState extends CartState {}

class CartLoadingState extends CartState {}

class CartLoadedState extends CartState {
  final List<CartItemModel> items;
  final int cartPrice;
  final int? selectedCartItem;

  const CartLoadedState(this.items, this.cartPrice, this.selectedCartItem);

  @override
  List<Object?> get props => [items, cartPrice, selectedCartItem];
}

class CartErrorState extends CartState {
  final String message;

  const CartErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
