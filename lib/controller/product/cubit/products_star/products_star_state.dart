part of 'products_star_cubit.dart';

sealed class ProductsStarState extends Equatable {
  const ProductsStarState();

  @override
  List<Object> get props => [];
}

final class ProductsStarInitial extends ProductsStarState {}

class ProductsStarInitialState extends ProductsStarState {
  const ProductsStarInitialState();
}

class ProductsStarLoadedState extends ProductsStarState {
  final List<ProductModel> starProducts;
  const ProductsStarLoadedState({required this.starProducts});
}

class ProductsStarErrorState extends ProductsStarState {
  final String message;

  const ProductsStarErrorState({required this.message});

  @override
  List<Object> get props => [message];
}

class ProductsStarEmptyState extends ProductsStarState {
  const ProductsStarEmptyState();
}
