part of 'orders_cubit.dart';

sealed class OrdersState extends Equatable {
  const OrdersState();

  @override
  List<Object> get props => [];
}

final class OrdersInitialState extends OrdersState {}

final class OrdersDoneState extends OrdersState {
  final List<OrderModel> orders;
  final OrderModel selectedOrder;
  final bool showDeleteButton;
  const OrdersDoneState(
      {required this.orders,
      required this.selectedOrder,
      this.showDeleteButton = true});
  @override
  List<Object> get props => [orders, selectedOrder, showDeleteButton];
}

final class OrdersEmptyState extends OrdersState {}

final class OrdersErrorState extends OrdersState {
  final String message;
  const OrdersErrorState({required this.message});
}
