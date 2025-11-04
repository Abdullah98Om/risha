import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/model/order/order_model.dart';
import '../../../controller/orders/my_orders/orders_cubit.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/utility/constant.dart';
import '../../../core/widgets/my_button.dart';
import 'price_part_widget.dart';
import 'state_order.dart';

class ShortOrderCardWidget extends StatelessWidget {
  final OrderModel order;
  final int index;
  const ShortOrderCardWidget(
      {super.key, required this.order, required this.index});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [productShadow]),
          child: Column(
            children: [
              // state order && header info
              StateOrder(order: order),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Column(
                  children: [
                    // price order part
                    FadeInUp(
                      child: PricePart(
                          finalPrice: convertPrice(order.finalPrice),
                          price: convertPrice(order.finalPrice),
                          deliveryPrice: convertPrice(order.country.price)),
                    ),

                    SizedBox(height: 16.h),
                    FadeInUp(
                      child: MyButton(
                          title: "عرض الطلب",
                          color: AppColor.color2,
                          onTap: () {
                            final cubit = context.read<OrdersCubit>();
                            cubit.selectedOrder(index);
                            Navigator.pushNamed(context, RoutesName.showOrder,
                                arguments: cubit);
                            // Get.toNamed('/${MyPages.showOrder}');
                          }),
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              )
            ],
          ),
        ),
        SizedBox(height: 16.h)
      ],
    );
  }
}
