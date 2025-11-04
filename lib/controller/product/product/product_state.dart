part of 'product_cubit.dart';

sealed class ProductState extends Equatable {
  final List<ProductModel> products;
  final int productsCount;

  const ProductState({required this.products, required this.productsCount});

  @override
  List<Object?> get props => [products, productsCount];
}

class ProductInitialState extends ProductState {
  ProductInitialState() : super(products: [], productsCount: 0);
}

class ProductLoadedState extends ProductState {
  const ProductLoadedState(
      {required super.products, required super.productsCount});
}

class ProductErrorState extends ProductState {
  final String message;

  ProductErrorState({required this.message})
      : super(
          products: [],
          productsCount: 0,
        );

  @override
  List<Object> get props => [message];
}

class ProductEmptyState extends ProductState {
  ProductEmptyState()
      : super(
          products: [],
          productsCount: 0,
        );
}

class ChanageSelectedProductsState extends ProductState {
  const ChanageSelectedProductsState(
      {required super.products, required super.productsCount});
}
