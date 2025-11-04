import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/controller/cart/cubit/cart_state.dart';
import 'package:risha/core/utility/show_image.dart';

import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import 'package:risha/view/pages/home/widgets/title_sections.dart';

import '../../../core/theme/app_color.dart';
import '../../../core/utility/app_image_url.dart';
import '../../../core/utility/constant.dart';
import '../../../core/utility/converter.dart';
import '../../../core/widgets/my_network_image.dart';

class CartItemPage extends StatelessWidget {
  // final CartItemModel cartItemModel;
  // final int index;
  const CartItemPage({
    super.key,
    // required this.cartItemModel,
    // required this.index
  });

  @override
  Widget build(BuildContext context) {
    final currentState = context.read<CartCubit>().state as CartLoadedState;
    return Scaffold(
      appBar: myAppBar(title: "عنصر السلة"),
      body: Padding(
          padding: EdgeInsets.all(16.w),
          child: ListView(children: [
            FadeInUp(
              duration: const Duration(milliseconds: 400),
              from: 25,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.h),
                decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          offset: const Offset(0, 4),
                          color: Colors.grey.withOpacity(0.05),
                          blurRadius: 8)
                    ],
                    borderRadius: BorderRadius.circular(15.r)),
                child: Row(
                  children: [
                    SizedBox(width: 8.w),
                    // image
                    Container(
                      height: MediaQuery.of(context).size.width * 0.3,
                      width: MediaQuery.of(context).size.width * 0.3,
                      // height: Responsive.heightScreen(context) * 0.27,
                      padding: EdgeInsets.all(16.w),
                      decoration: const BoxDecoration(
                          color: AppColor.backgroundColor,
                          shape: BoxShape.circle),
                      child: ClipOval(
                        child: currentState
                                    .items[currentState.selectedCartItem!]
                                    .product !=
                                null
                            ? MyNetworkImage(
                                url: currentState
                                    .items[currentState.selectedCartItem!]
                                    .product!
                                    .images
                                    .first
                                    .image,
                                fit: BoxFit.contain)
                            : Image.asset(AppImageUrl.logo,
                                fit: BoxFit.contain),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Container(
                        // height: Responsive.heightScreen(context) * 0.27,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15.r)),
                        padding: EdgeInsets.symmetric(
                            horizontal: 7.w, vertical: 5.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(height: 8.h),
                            // product name
                            Text(
                              currentState.items[currentState.selectedCartItem!]
                                          .product !=
                                      null
                                  ? currentState
                                      .items[currentState.selectedCartItem!]
                                      .product!
                                      .name
                                  : "---",
                              maxLines: 1,
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: AppColor.primaryColor,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold),
                            ),
                            // section name
                            Text(
                              "x${currentState.items[currentState.selectedCartItem!].count}",
                              // cartItem.product != null
                              //     ? cartItem.product!.available
                              //         ? cartItem.product!.section.name
                              //         : "غير متوفر الآن"
                              //     : "----",
                              maxLines: 1,
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: AppColor.color2,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8.h),
                            // price
                            Text(
                              convertPrice(currentState
                                          .items[currentState.selectedCartItem!]
                                          .product !=
                                      null
                                  ? currentState
                                      .items[currentState.selectedCartItem!]
                                      .product!
                                      .priceItem(currentState
                                          .items[currentState.selectedCartItem!]
                                          .count)
                                  : 0),
                              maxLines: 1,
                              softWrap: true,
                              textDirection: TextDirection.ltr,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: AppColor.primaryColor,
                                  fontSize: 18.sp,
                                  fontFamily: enFont,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 24.h),
                            // + 99 -
                            // const IncDecCartItem(),
                            // SizedBox(height: 4.h),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            if (currentState
                .items[currentState.selectedCartItem!].designImages.isNotEmpty)
              FadeInUp(
                  duration: const Duration(milliseconds: 400),
                  from: 50,
                  child: const TitleSection(mainTitleSection: "التصاميم")),
            if (currentState
                .items[currentState.selectedCartItem!].designImages.isNotEmpty)
              SizedBox(height: 4.h),
            // desgins
            if (currentState
                .items[currentState.selectedCartItem!].designImages.isNotEmpty)
              FadeInUp(
                duration: const Duration(milliseconds: 400),
                from: 50,
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    for (int i = 0;
                        i <
                            currentState.items[currentState.selectedCartItem!]
                                .designImages.length;
                        i++)
                      if (currentState.items[currentState.selectedCartItem!]
                              .designImages[i] !=
                          "")
                        InkWell(
                          onTap: () {
                            showImage(
                                context: context,
                                title: "تصميمي",
                                image: currentState
                                    .items[currentState.selectedCartItem!]
                                    .designImages[i],
                                fromFile: true);
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.w),
                            margin: EdgeInsets.all(5.w),
                            width: MediaQuery.of(context).size.width * 0.2,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border:
                                    Border.all(color: AppColor.secondryColor)),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10.r),
                              child: Image.file(File(currentState
                                  .items[currentState.selectedCartItem!]
                                  .designImages[i])),
                            ),
                          ),
                        )
                  ],
                ),
              ),
            SizedBox(height: 16.h),

            // icons
            if (currentState
                .items[currentState.selectedCartItem!].iconImages.isNotEmpty)
              FadeInUp(
                  duration: const Duration(milliseconds: 400),
                  from: 75,
                  child: const TitleSection(mainTitleSection: "الملصقات")),
            if (currentState
                .items[currentState.selectedCartItem!].iconImages.isNotEmpty)
              SizedBox(height: 4.h),
            if (currentState
                .items[currentState.selectedCartItem!].iconImages.isNotEmpty)
              FadeInUp(
                duration: const Duration(milliseconds: 400),
                from: 75,
                child: BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    return Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        for (int i = 0;
                            i <
                                currentState
                                    .items[currentState.selectedCartItem!]
                                    .iconImages
                                    .length;
                            i++)
                          InkWell(
                            onTap: () {
                              showImage(
                                  context: context,
                                  title: "الملصق",
                                  image: currentState
                                      .items[currentState.selectedCartItem!]
                                      .iconImages[i]
                                      .file
                                      .path,
                                  fromFile: true);
                            },
                            child: Container(
                              padding: EdgeInsets.all(8.w),
                              margin: EdgeInsets.all(5.w),
                              width: MediaQuery.of(context).size.width * 0.2,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color: AppColor.secondryColor)),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.r),
                                child: Image.file(
                                  currentState
                                      .items[currentState.selectedCartItem!]
                                      .iconImages[i]
                                      .file,
                                ),
                              ),
                            ),
                          )
                      ],
                    );
                  },
                ),
              ),
            SizedBox(height: 16.h),
            // FadeInUp(
            //   duration: const Duration(milliseconds: 400),
            //   from: 100,
            //   child: MyButton(
            //       title: "اضافة تصميم جديد",
            //       color: AppColor.color2,
            //       textColor: Colors.white,
            //       onTap: () {
            //         // Get.toNamed("/${MyPages.createDesignForOrder}");
            //       }),
            // )
          ])),
    );
  }
}
