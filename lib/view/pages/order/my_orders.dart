import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/di/dependancy_injection.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';

import '../../../controller/orders/my_orders/orders_cubit.dart';
import '../../widgets/order/short_order_card_widget.dart';

class MyOrders extends StatelessWidget {
  const MyOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OrdersCubit>(),
      child: Scaffold(
        appBar: myAppBar(title: "طلباتي"),
        body: Builder(builder: (context) {
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: BlocBuilder<OrdersCubit, OrdersState>(
              builder: (context, state) {
                if (state is OrdersInitialState) {
                  return loader();
                } else if (state is OrdersDoneState) {
                  return NotificationListener(
                    onNotification: (notification) {
                      if (notification is ScrollUpdateNotification) {
                        if (notification.metrics.pixels >=
                            notification.metrics.maxScrollExtent - 200) {
                          final cubit = context.read<OrdersCubit>();
                          if (!cubit.isLoading && cubit.hasMore) {
                            cubit.getMyOrders();
                          }
                        }
                      }
                      return false;
                    },
                    child: ListView.builder(
                      itemCount: state.orders.length + 1,
                      itemBuilder: (context, index) {
                        if (index < state.orders.length) {
                          return ShortOrderCardWidget(
                              index: index, order: state.orders[index]);
                        } else {
                          final cubit = context.read<OrdersCubit>();
                          return Visibility(
                            visible: cubit.hasMore,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: loader(),
                            ),
                          );
                        }
                      },
                    ),
                  );
                } else if (state is OrdersEmptyState) {
                  return const Center(
                    child: EmptyText(txt: "لا توجد طلبات"),
                  );
                } else if (state is OrdersErrorState) {
                  return Center(
                    child: EmptyText(txt: state.message),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          );
        }),
      ),
    );
  }
}
