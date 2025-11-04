import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/core/utility/media_query.dart';
import 'package:risha/core/widgets/my_network_image.dart';
import 'package:risha/model/order/item_order_model.dart';
import 'package:risha/view/widgets/my_divider.dart';

import '../../../core/theme/app_color.dart';
import '../../../core/utility/constant.dart';
import '../../../core/utility/show_image.dart';
import '../../../model/local/cart/cart_item_model.dart';

class ItemsOrder extends StatelessWidget {
  final List<dynamic> items;
  const ItemsOrder({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Column(
          children: [
            SizedBox(height: 12.h),
            // titlet row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 30.w,
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    size: 20,
                    color: AppColor.greyColor,
                  ),
                ),
                SizedBox(
                  width: 30.w,
                ),
                // product name
                Expanded(
                  child: Text(
                    "المنتج",
                    textAlign: TextAlign.start,
                    maxLines: 1,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: AppColor.greyColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                // count item
                SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.12,
                  child: Text(
                    "العدد",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: AppColor.greyColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ),

                // price item
                SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.25,
                  child: Text(
                    "السعر",
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: AppColor.greyColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            const MyDivider(),

            SizedBox(height: 8.h),

            // for (ItemModel i in items)
            SizedBox(
              // height: MediaQuery.sizeOf(context).height * 0.2,
              width: MediaQuery.sizeOf(context).width,
              child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // product image
                            Container(
                              width: 35.w,
                              height: 35.w,
                              padding: const EdgeInsets.all(3),
                              margin: EdgeInsets.only(left: 5.w),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  // borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                      color: AppColor.primaryColorShade
                                          .withOpacity(0.4))),
                              child: const MyNetworkImage(
                                  url:
                                      "https://images.immediate.co.uk/production/volatile/sites/30/2020/08/chorizo-mozarella-gnocchi-bake-cropped-9ab73a3.jpg?resize=768,574"),
                            ),
                            // product name
                            Expanded(
                              child: Text(
                                "اسم المنتج",
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            // count item
                            SizedBox(
                              // color: Colors.amber,
                              width: MediaQuery.sizeOf(context).width * 0.12,
                              child: Text(
                                "4",
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            // price item
                            SizedBox(
                              // color: Colors.red,
                              width: MediaQuery.sizeOf(context).width * 0.25,
                              child: Text(
                                "120,000,000 IQD",
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.ltr,
                                maxLines: 2,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: enFont,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                      ],
                    );
                  }),
            ),
          ],
        ));
  }
}

class ItemsOrderCardForDetailes extends StatelessWidget {
  final List<CartItemModel> items;
  final int price;
  const ItemsOrderCardForDetailes(
      {super.key, required this.items, required this.price});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(16.w),
          color: Colors.white,
          child: Column(
            children: [
              SizedBox(height: 12.h),
              // titlet row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 25.w,
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      size: 20,
                      color: AppColor.greyColor,
                    ),
                  ),
                  SizedBox(
                    width: 30.w,
                  ),
                  // product name
                  Expanded(
                    child: Text(
                      "المنتج",
                      textAlign: TextAlign.start,
                      maxLines: 1,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: AppColor.greyColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  // count item
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.13,
                    child: Text(
                      "العدد",
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: AppColor.greyColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold),
                    ),
                  ),

                  // price item
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.25,
                    child: Text(
                      "السعر",
                      textAlign: TextAlign.end,
                      maxLines: 2,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: AppColor.greyColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              const MyDivider(),

              SizedBox(height: 8.h),

              // for (ItemModel i in items)
              Expanded(
                child: SizedBox(
                  // height: MediaQuery.sizeOf(context).height * 0.25,
                  width: MediaQuery.sizeOf(context).width,
                  child: ListView.builder(
                      // physics: const NeverScrollableScrollPhysics(),
                      // shrinkWrap: true,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // product image
                                Container(
                                    width: 40.w,
                                    height: 40.w,
                                    padding: EdgeInsets.all(5.w),
                                    margin: EdgeInsets.only(left: 5.w),
                                    decoration: BoxDecoration(
                                        color: AppColor.backgroundColor,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: AppColor.greyColor)
                                        // borderRadius: BorderRadius.circular(8.r),
                                        ),
                                    child: ClipOval(
                                      child: InkWell(
                                          onTap: () {
                                            showImage(
                                                context: context,
                                                title:
                                                    items[index].product!.name,
                                                image: items[index]
                                                    .product!
                                                    .images
                                                    .first
                                                    .image);
                                          },
                                          child: MyNetworkImage(
                                              url: items[index]
                                                  .product!
                                                  .images
                                                  .first
                                                  .image)),
                                    )),
                                // product name
                                SizedBox(width: 5.w),
                                Expanded(
                                  child: Text(
                                      items[index].product!.name.length > 18
                                          ? "${items[index].product!.name.substring(0, 17)} .."
                                          : items[index].product!.name,
                                      textAlign: TextAlign.start,
                                      maxLines: 1,
                                      softWrap: true,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: AppColor.primaryColor,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w600)),
                                ),
                                // count item
                                SizedBox(
                                  // color: Colors.amber,
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.14,
                                  child: Text(
                                    "x${items[index].count}",
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    softWrap: true,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: AppColor.secondryColor,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                // price item
                                SizedBox(
                                  // color: Colors.red,
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.25,
                                  child: Text(
                                    convertPrice(items[index].price),
                                    textAlign: TextAlign.start,
                                    textDirection: TextDirection.ltr,
                                    maxLines: 2,
                                    softWrap: true,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontFamily: enFont,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                                color: AppColor.primaryColor.withOpacity(0.1)),
                            // SizedBox(height: 16.h),
                          ],
                        );
                      }),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 16,
          width: appWidth(context),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            height: 60.h,
            width: MediaQuery.sizeOf(context).width * 0.5,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: AppColor.backgroundColor,
                borderRadius: BorderRadius.circular(30.r)),
            child: Text(
              convertPrice(price),
              maxLines: 2,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: TextStyle(
                  color: AppColor.color2,
                  fontSize: 22.sp,
                  fontFamily: enFont,
                  fontWeight: FontWeight.bold),
            ),
          ),
        )
      ],
    );
  }
}

class ItemsOrderForDetailes extends StatelessWidget {
  final List<ItemOrderModel> items;
  const ItemsOrderForDetailes({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(height: 12.h),
          // titlet row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 25.w,
                child: const Icon(
                  Icons.camera_alt_rounded,
                  size: 20,
                  color: AppColor.greyColor,
                ),
              ),
              SizedBox(
                width: 30.w,
              ),
              // product name
              Expanded(
                child: Text(
                  "المنتج",
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: AppColor.greyColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold),
                ),
              ),
              // count item
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.13,
                child: Text(
                  "العدد",
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: AppColor.greyColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold),
                ),
              ),

              // price item
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.25,
                child: Text(
                  "السعر",
                  textAlign: TextAlign.end,
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: AppColor.greyColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          const MyDivider(),

          SizedBox(height: 8.h),

          // for (ItemModel i in items)
          Expanded(
            child: SizedBox(
              // height: MediaQuery.sizeOf(context).height * 0.25,
              width: MediaQuery.sizeOf(context).width,
              child: ListView.builder(
                  // physics: const NeverScrollableScrollPhysics(),
                  // shrinkWrap: true,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // product image
                            Container(
                                width: 50.w,
                                height: 50.w,
                                padding: EdgeInsets.all(5.w),
                                margin: EdgeInsets.only(left: 5.w),
                                decoration: BoxDecoration(
                                    color: AppColor.backgroundColor,
                                    shape: BoxShape.circle,
                                    border:
                                        Border.all(color: AppColor.greyColor)
                                    // borderRadius: BorderRadius.circular(8.r),
                                    ),
                                child: ClipOval(
                                  child: InkWell(
                                      onTap: () {
                                        showImage(
                                            context: context,
                                            title: items[index].product.name,
                                            image: items[index]
                                                .product
                                                .images
                                                .first
                                                .image);
                                      },
                                      child: MyNetworkImage(
                                          url: items[index]
                                              .product
                                              .images
                                              .first
                                              .image)),
                                )),
                            // product name
                            SizedBox(width: 5.w),
                            Expanded(
                              child: Text(items[index].product.name,
                                  textAlign: TextAlign.start,
                                  maxLines: 1,
                                  softWrap: true,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: AppColor.primaryColor,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500)),
                            ),
                            // count item
                            SizedBox(
                              // color: Colors.amber,
                              width: MediaQuery.sizeOf(context).width * 0.14,
                              child: Text(
                                items[index].quantity.toString(),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: AppColor.secondryColor,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            // price item
                            SizedBox(
                              // color: Colors.red,
                              width: MediaQuery.sizeOf(context).width * 0.25,
                              child: Text(
                                convertPrice(items[index].price),
                                textAlign: TextAlign.start,
                                textDirection: TextDirection.ltr,
                                maxLines: 2,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: AppColor.color2,
                                    fontFamily: enFont,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Wrap(
                          alignment: WrapAlignment.start,
                          children: [
                            for (var i in items[index].design)
                              // product image
                              Container(
                                  width: 50.w,
                                  height: 50.w,
                                  padding: EdgeInsets.all(5.w),
                                  margin: EdgeInsets.only(left: 5.w),
                                  decoration: BoxDecoration(
                                      color: AppColor.backgroundColor,
                                      border:
                                          Border.all(color: AppColor.greyColor)
                                      // borderRadius: BorderRadius.circular(8.r),
                                      ),
                                  child: InkWell(
                                      onTap: () {
                                        showImage(
                                            context: context,
                                            title: "التصميم",
                                            image: i.image);
                                      },
                                      child: MyNetworkImage(url: i.image))),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Wrap(
                          children: [
                            for (var i in items[index].logos)
                              // product image
                              Container(
                                  width: 50.w,
                                  height: 50.w,
                                  padding: EdgeInsets.all(5.w),
                                  margin: EdgeInsets.only(left: 5.w),
                                  decoration: BoxDecoration(
                                      color: AppColor.backgroundColor,
                                      border:
                                          Border.all(color: AppColor.greyColor)
                                      // borderRadius: BorderRadius.circular(8.r),
                                      ),
                                  child: InkWell(
                                      onTap: () {
                                        showImage(
                                            context: context,
                                            title: "لوغو",
                                            image: i.image);
                                      },
                                      child: MyNetworkImage(url: i.image))),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        const MyDivider(),
                        SizedBox(height: 8.h),
                      ],
                    );
                  }),
            ),
          ),
        ],
      ),
    );
  }
}
