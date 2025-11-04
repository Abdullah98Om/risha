import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/core/utility/app_string.dart';
import 'package:risha/core/utility/app_toast.dart';
import 'package:risha/model/order/order_model.dart';
import 'package:risha/servicies/order_services.dart';

part 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrderServices _orderServices;
  OrdersCubit(this._orderServices) : super(OrdersInitialState()) {
    getMyOrders();
  }
  bool hasMore = true;
  bool isLoading = false;
  int currentPage = 1;
  int? nextPage;
  int? previousPage;
  int pagesCount = 0;
  int ordersCount = 0;
  getMyOrders() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    final response = await _orderServices.getMyOrders(page: currentPage);
    response.fold((fuaild) {
      emit(OrdersErrorState(message: fuaild.message));
    }, (list) {
      if (list.isEmpty) {
        emit(OrdersEmptyState());
      } else {
        List<OrderModel> newOrders = list[0] as List<OrderModel>;
        final existingOrders =
            state is OrdersDoneState ? (state as OrdersDoneState).orders : [];

        final List<OrderModel> allOrders = [...existingOrders];
        for (var ord in newOrders) {
          if (!allOrders.any((p) => p.id == ord.id)) {
            allOrders.add(ord);
          }
        }
        pagesCount = list[1];
        ordersCount = list[2] ?? 0;
        nextPage = list[3];
        previousPage = list.length > 4 ? list[4] : null;

        hasMore = nextPage != null;
        if (nextPage != null) currentPage = nextPage!;
        emit(
            OrdersDoneState(orders: allOrders, selectedOrder: allOrders.first));
      }
    });
    isLoading = false;
  }

  selectedOrder(int index) {
    if (state is OrdersDoneState) {
      final currenState = state as OrdersDoneState;

      emit(OrdersDoneState(
          orders: currenState.orders,
          selectedOrder: currenState.orders[index]));
    }
  }

  cansleOrder(context) async {
    if (state is OrdersDoneState) {
      final currenState = state as OrdersDoneState;
      emit(OrdersDoneState(
          orders: currenState.orders,
          selectedOrder: currenState.selectedOrder,
          showDeleteButton: false));
      final response =
          await _orderServices.cancelOrder(currenState.selectedOrder.id);
      response.fold((onLeft) {
        AppToast.show(message: onLeft.message);
        emit(OrdersDoneState(
            orders: currenState.orders,
            selectedOrder: currenState.selectedOrder,
            showDeleteButton: true));
      }, (onRight) {
        final updatedOrders = List<OrderModel>.from(currenState.orders)
          ..removeWhere((ord) => ord.id == currenState.selectedOrder.id);

        emit(OrdersDoneState(
            orders: updatedOrders,
            selectedOrder: currenState.selectedOrder,
            showDeleteButton: true));
        Navigator.pop(context);
        AppToast.show(message: AppString.doneCancelOrder);
      });
    }
  }
}
