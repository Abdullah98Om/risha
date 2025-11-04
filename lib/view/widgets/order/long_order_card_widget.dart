import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/model/order/order_model.dart';

import '../../../core/utility/constant.dart';
import '../my_divider.dart';
import 'customer_info_widget.dart';
import 'price_part_widget.dart';
import 'state_order.dart';

class LongOrderCardWidget extends StatelessWidget {
  final OrderModel order;
  const LongOrderCardWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [productShadow]),
      child: Column(
        children: [
          // state order && header info
          StateOrder(order: order),
          const MyDivider(),

          // SizedBox(height: 4.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              children: [
                // customer info
                FadeInRight(child: CusomerInfoWidget(order: order)),
                // const MyDivider(),

                SizedBox(height: 8.h),

                // price order part
                FadeInUp(
                  child: PricePart(
                      finalPrice: convertPrice(order.finalPrice),
                      price: convertPrice(order.price),
                      deliveryPrice: convertPrice(order.country.price)),
                ),

                SizedBox(height: 8.h),
              ],
            ),
          )
        ],
      ),
    );
  }
}
