import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/core/utility/enums.dart';
import 'package:risha/model/order/order_model.dart';

import '../../../core/theme/app_color.dart';
import '../../../core/utility/constant.dart';

class StateOrder extends StatelessWidget {
  final OrderModel order;
  const StateOrder({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      child: ListTile(
        leading: Container(
          width: 50.w,
          height: 50.w,
          decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: BorderRadius.circular(10.r)),
          child: Icon(
            Icons.person,
            color: AppColor.secondryColor,
            size: 25.sp,
          ),
        ),
        title: Text(
          order.customerName != '' ? order.customerName : 'لا يوجد أسم مستخدم',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: true,
          style: TextStyle(
              color: AppColor.secondryColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          convertDate(date: order.createAt)
          // "2025-03-20 , 12:45 PM"
          ,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.end,
          textDirection: TextDirection.ltr,
          softWrap: true,
          style: TextStyle(
              color: AppColor.greyColor.withOpacity(0.5),
              fontSize: 12.sp,
              fontFamily: enFont,
              fontWeight: FontWeight.bold),
        ),
        trailing: Builder(builder: (context) {
          final status = statusFromString(order.status);
          String stateText = "";
          switch (status) {
            case StatusOrder.processing:
              stateText = "قيد المراجعة";
              break;
            case StatusOrder.shipped:
              stateText = "تم الشحن";
              break;

            case StatusOrder.delivered:
              stateText = "تم التوصيل";
              break;
            case StatusOrder.canceled:
              stateText = "مرفوض";
              break;
            default:
              stateText = "قيد المراجعة";
          }

          return Text(
            stateText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
            style: TextStyle(
                color: status == StatusOrder.canceled
                    ? AppColor.secondryColor
                    : status == StatusOrder.delivered
                        ? AppColor.color2
                        : Colors.amber,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold),
          );
        }),
      ),
    );
  }
}
