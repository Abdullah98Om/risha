part of 'products_section_cubit.dart';

sealed class ProductsSectionState extends Equatable {
  const ProductsSectionState();

  @override
  List<Object> get props => [];
}

class ProductsSectionInitialState extends ProductsSectionState {
  const ProductsSectionInitialState();
}

class ProductsSectionLoadedState extends ProductsSectionState {
  final List<ProductModel> products;
  final int productsCount;

  const ProductsSectionLoadedState(
      {required this.products, required this.productsCount});

  @override
  List<Object> get props => [products, productsCount];
}

class ProductsSectionErrorState extends ProductsSectionState {
  final String message;

  const ProductsSectionErrorState({required this.message});

  @override
  List<Object> get props => [message];
}

class ProductsSectionEmptyState extends ProductsSectionState {
  const ProductsSectionEmptyState();
}
