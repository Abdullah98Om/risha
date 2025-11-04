import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/orders/my_orders/orders_cubit.dart';
import 'package:risha/core/utility/enums.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';
import 'package:risha/view/widgets/order/long_order_card_widget.dart';

import '../../../core/theme/app_color.dart';
import '../../../core/widgets/my_button.dart';
import '../../widgets/order/items_order.dart';

class ShowOrder extends StatelessWidget {
  const ShowOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColor.primaryColor,
            foregroundColor: Colors.white,
            centerTitle: true,
            title: Text(
              "عرض الطلب",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            bottom: TabBar(
                labelColor: Colors.white,
                unselectedLabelColor: AppColor.greyColor,
                indicatorColor: Colors.white,
                dividerColor: AppColor.primaryColor.withOpacity(0.5),
                tabs: [
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                      child: Center(
                          child: Text(
                        "الطلب",
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ))),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                      child: Center(
                          child: Text(
                        "العناصر",
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ))),
                ]),
          ),
          body: TabBarView(
            children: [
              // order info
              Padding(
                padding: EdgeInsets.all(16.w),
                child: SingleChildScrollView(
                  child: BlocBuilder<OrdersCubit, OrdersState>(
                    builder: (context, state) {
                      if (state is OrdersDoneState) {
                        final status =
                            statusFromString(state.selectedOrder.status);
                        return Column(
                          children: [
                            // order card
                            LongOrderCardWidget(order: state.selectedOrder),
                            SizedBox(height: 24.h),
                            // send order
                            if (status == StatusOrder.processing)
                              state.showDeleteButton
                                  ? MyButton(
                                      title: "الغاء الطلب",
                                      color: AppColor.secondryColor,
                                      onTap: () {
                                        if (state.selectedOrder.status ==
                                            StatusOrder.processing.name) {
                                          context
                                              .read<OrdersCubit>()
                                              .cansleOrder(context);
                                        } else {
                                          print("object");
                                        }
                                      },
                                    )
                                  : loader(),
                            if (status == StatusOrder.processing)
                              SizedBox(height: 24.h),
                          ],
                        );
                      } else {
                        return const Center(
                            child: EmptyText(txt: "لا يوجد طلب"));
                      }
                    },
                  ),
                ),
              ),
              // items
              BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  if (state is OrdersDoneState) {
                    return ItemsOrderForDetailes(
                        items: state.selectedOrder.orderItems);
                  } else {
                    return const Center(child: EmptyText(txt: "لا يوجد طلب"));
                  }
                },
              ),
            ],
          )),
    );
  }
}
