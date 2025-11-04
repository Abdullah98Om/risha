import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../controller/cart/cubit/cart_cubit.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/utility/constant.dart';
import '../../../model/local/cart/cart_item_model.dart';
import '../../../model/product/product_model.dart';

class IncDecCartItem extends StatelessWidget {
  final ProductModel product;
  final CartItemModel? item;
  const IncDecCartItem({super.key, required this.product, required this.item});

  @override
  Widget build(BuildContext context) {
    return item != null
        ? Container(
            height: 50.h,
            // width: MediaQuery.of(context).size.width * 0.4,
            // width: MediaQuery.of(context).size.width * 0.45,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: AppColor.backgroundColor,
                borderRadius: BorderRadius.circular(60.r)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // +
                InkWell(
                  onTap: () {
                    context.read<CartCubit>().updateCount(item!, true);
                  },
                  child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 8.w),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColor.primaryColor, width: 2)),
                      child: Icon(
                        Icons.add,
                        color: AppColor.primaryColor,
                        size: 25.sp,
                      )),
                ),

                // count item

                Container(
                    width: MediaQuery.of(context).size.width * 0.1,
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Text(
                      item != null ? item!.count.toString() : "1",
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: TextStyle(
                          fontFamily: enFont,
                          color: AppColor.primaryColor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold),
                    )),
                // -
                InkWell(
                  onTap: () {
                    context.read<CartCubit>().updateCount(item!, false);
                  },
                  child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 8.w),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColor.primaryColor, width: 2)),
                      child: Icon(
                        Icons.remove,
                        color: AppColor.primaryColor,
                        size: 25.sp,
                      )),
                ),
              ],
            ))
        : const SizedBox.shrink();
  }
}
