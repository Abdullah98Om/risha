part of 'product_search_cubit.dart';

sealed class ProductSearchState extends Equatable {
  const ProductSearchState();

  @override
  List<Object> get props => [];
}

final class ProductSearchInitialState extends ProductSearchState {}

final class ProductSearchDoneState extends ProductSearchState {
  final List<ProductModel> products;
  const ProductSearchDoneState({required this.products});

  @override
  List<Object> get props => [products];
}

final class ProductSearchEmptyState extends ProductSearchState {}

final class ProductSearchErrorState extends ProductSearchState {
  final String message;
  const ProductSearchErrorState({required this.message});
  @override
  List<Object> get props => [message];
}
