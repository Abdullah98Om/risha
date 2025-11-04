import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/constant.dart';
import 'package:risha/core/utility/media_query.dart';
import 'package:risha/core/widgets/my_button.dart';
import 'package:risha/model/order/order_model.dart';

import '../../../core/theme/app_color.dart';
import '../my_divider.dart';

class CusomerInfoWidget extends StatelessWidget {
  final OrderModel order;
  const CusomerInfoWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // const Divider(),
        SizedBox(height: 6.h),
        // name
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.3,
              child: Text(
                "الأسم",
                textAlign: TextAlign.start,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColor.greyColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
            Expanded(
              child: Text(
                order.customerName,
                textAlign: TextAlign.end,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColor.primaryColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        const MyDivider(), SizedBox(height: 6.h),

        // phone
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.3,
              child: Text(
                "الهاتف",
                textAlign: TextAlign.start,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColor.greyColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
            Expanded(
              child: Text(
                order.phone != "" ? order.phone : "0xxxxxxxxxx",
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.start,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColor.primaryColor,
                    fontFamily: enFont,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
          ],
        ),

        SizedBox(height: 6.h),
        const MyDivider(), SizedBox(height: 6.h),
        // city
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.3,
              child: Text(
                "المحافظة",
                textAlign: TextAlign.start,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColor.greyColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
            Expanded(
              child: Text(
                order.country.name,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.start,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColor.primaryColor,
                    fontFamily: enFont,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        const MyDivider(),
        SizedBox(height: 6.h),

        // location
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.3,
              child: Text(
                "العنوان",
                textAlign: TextAlign.start,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColor.greyColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, RoutesName.myMap,
                        arguments: order);
                    // Get.toNamed("/${MyPages.map}");
                  },
                  // width: MediaQuery.sizeOf(context).width * 0.2,
                  child: Icon(
                    color: AppColor.color2,
                    size: 40.sp,
                    Icons.location_on_outlined,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        const MyDivider(),
        SizedBox(height: 6.h),
        // note
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: Text(
                "ملاحظات",
                textAlign: TextAlign.start,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                style: TextStyle(
                    color: AppColor.greyColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
            ),
            // show full Note
            SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.25,
                child: MyButton(
                    title: "عرض",
                    height: 40,
                    icon: Icons.note,
                    color: AppColor.color2,
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return Container(
                            height: appHeight(context) * 0.5,
                            width: appWidth(context),
                            padding: EdgeInsets.only(
                                left: 16.w,
                                right: 16.w,
                                top: 24.h,
                                bottom: 24.h),
                            color: AppColor.backgroundColor,
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 50.h,
                                    margin: EdgeInsets.only(bottom: 16.h),
                                    color: AppColor.primaryColor,
                                    child: Center(
                                      child: Text(
                                        'الملاحظات',
                                        style: TextStyle(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white),
                                      ),
                                    ),
                                  ),
                                  Center(
                                    child: Text(
                                      order.note != ''
                                          ? order.note
                                          : 'لا توجد ملاحظات ..',
                                      style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.secondryColor),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }))
          ],
        ),

        // SizedBox(height: 24.h),
        // const MyDivider()
      ],
    );
  }
}
