import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/controller/cart/cubit/cart_state.dart';
import 'package:risha/core/theme/app_color.dart';
import 'package:risha/core/utility/constant.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/core/utility/media_query.dart';
import 'package:risha/core/widgets/my_network_image.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/model/product/product_model.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';

import '../../../controller/designer/cubit/designer_cubit.dart';
import '../../../controller/product/product_detaile/product_detailes_cubit.dart';
import '../../../core/di/dependancy_injection.dart';
import '../../../core/widgets/back_icon_widget.dart';
import '../../../core/utility/enums.dart';
import '../../../core/widgets/my_button.dart';
import '../../widgets/product/inc_dec_cart_item.dart';

class ProductDetaile extends StatelessWidget {
  const ProductDetaile({super.key});

  addToCart(ProductModel product, BuildContext maincontext) {
    showModalBottomSheet(
        backgroundColor: AppColor.primaryColor,
        context: maincontext,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        builder: (context) {
          return SizedBox(
            height: MediaQuery.sizeOf(context).width * 0.5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeInUp(
                  from: 100,
                  child: ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      if (product.images.isNotEmpty) {
                        Navigator.pushNamed(
                            context, RoutesName.createDesignForOrder,
                            arguments: maincontext.read<DesignerCubit>()
                              ..initOptions(product));
                        // Get.toNamed("/${MyPages.createDesignForOrder}");
                      } else {
                        mySnackBar(
                            // colorText: AppColor.primaryColor,
                            title: product.name,
                            body: "المنتج لا يحتوي على صور للتصميم",
                            context: context);
                        // mySnackBar(
                        //     colorText: primaryColor,
                        //     title: state.product!.name,
                        //     icon: Icons.image_not_supported_rounded,
                        //     body: "المنتج لا يحتوي على صور للتصميم");
                      }
                    },
                    leading: Icon(Icons.draw, color: Colors.white, size: 30.sp),
                    trailing: Icon(Icons.arrow_forward_ios,
                        color: Colors.white, size: 20.sp),
                    title: Text(
                      "عمل تصمم",
                      style: TextStyle(color: Colors.white, fontSize: 22.sp),
                    ),
                    subtitle: Text(
                      "أبدء بصنع تصميمك الخاص",
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 14.sp),
                    ),
                  ),
                ),
                // Divider(
                //     color: Colors.white
                //         .withOpacity(0.3)),
                FadeInUp(
                  from: 120,
                  child: ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      if (product.logoOptions.isNotEmpty) {
                        Navigator.pushNamed(
                            context, RoutesName.createItemForCart,
                            arguments: maincontext.read<DesignerCubit>()
                              ..initOptions(product));
                      } else {
                        context.read<CartCubit>().addItem(context,
                            product: product,
                            count: 1,
                            designImages: [],
                            iconImages: []);
                      }
                    },
                    leading: Icon(Icons.shopping_cart,
                        color: Colors.white, size: 30.sp),
                    trailing: Icon(Icons.arrow_forward_ios,
                        color: Colors.white, size: 20.sp),
                    title: Text(
                      "أضافة للسلة",
                      style: TextStyle(color: Colors.white, fontSize: 22.sp),
                    ),
                    subtitle: Text(
                      "أذا كان لديك تصاميم جاهزة انتقل مباشرة",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 14.sp),
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DesignerCubit>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        // appBar: myAppBar(title: "product detaile"),
        body: BlocBuilder<ProductDetailesCubit, ProductDetailesState>(
          builder: (context, state) {
            if (state is ProductDetailesInitial) {
              return Stack(
                children: [
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height,
                    child: SingleChildScrollView(
                        child: Column(
                      children: [
                        // img
                        Stack(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 16.h),
                              width: appWidth(context),
                              height: appHeight(context) * 0.4,
                              child: ShaderMask(
                                  shaderCallback: (Rect bounds) {
                                    return const LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.white, // لون الخلفية
                                        Colors
                                            .transparent, // التدرج إلى الشفافية
                                      ],
                                      stops: [0.5, 1.0], // تعديل مدى التدرج
                                    ).createShader(bounds);
                                  },
                                  blendMode: BlendMode.dstIn,
                                  child: state.product.images.isNotEmpty
                                      ? PageView.builder(
                                          itemCount:
                                              state.product.images.length,
                                          itemBuilder: (context, index) {
                                            return MyNetworkImage(
                                                url: state.product.images[index]
                                                    .image,
                                                // "https://images.immediate.co.uk/production/volatile/sites/30/2020/08/chorizo-mozarella-gnocchi-bake-cropped-9ab73a3.jpg?resize=768,574",
                                                fit: BoxFit.contain);
                                          },
                                        )
                                      : Center(
                                          child: Text(
                                          "لا توجد صور للمنتج الآن",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: AppColor.color2,
                                              fontSize: 18.sp),
                                        ))),
                            ),
                            const BackIconWidget(
                              color: AppColor.color2,
                            )
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // info product
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // name && favoraite icon
                              FadeInUp(
                                duration: const Duration(milliseconds: 800),
                                from: 25,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        state.product.name,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: true,
                                        style: TextStyle(
                                            color: AppColor.primaryColor,
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Icon(
                                        state.product.star
                                            ? Icons.star
                                            : Icons.star_border,
                                        size: 30.sp,
                                        color: AppColor.color2)
                                  ],
                                ),
                              ),

                              SizedBox(height: 16.h),
                              // price after discount
                              FadeInUp(
                                duration: const Duration(milliseconds: 800),
                                from: 50,
                                child: SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.9,
                                  child: Row(
                                    children: [
                                      Text(
                                        convertPrice(state.product.getPrice()),
                                        maxLines: 1,
                                        textAlign: TextAlign.end,
                                        textDirection: TextDirection.ltr,
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: true,
                                        style: TextStyle(
                                            fontFamily: enFont,
                                            color: AppColor.primaryColor,
                                            fontSize: 24.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(width: 8.w),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.4,
                                        child: Text(
                                          convertPrice(state.product.price),
                                          maxLines: 1,
                                          textAlign: TextAlign.end,
                                          textDirection: TextDirection.ltr,
                                          overflow: TextOverflow.ellipsis,
                                          softWrap: true,
                                          style: TextStyle(
                                              fontFamily: enFont,
                                              color: AppColor.greyColor,
                                              fontSize: 16.sp,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              // SizedBox(height: 16.h),

                              // prive befor discount
                              // SizedBox(
                              //   width: MediaQuery.of(context).size.width *
                              //       0.9,
                              //   child: Text(
                              //     "100,000,000 IQD",
                              //     maxLines: 1,
                              //     textAlign: TextAlign.end,
                              //     textDirection: TextDirection.ltr,
                              //     overflow: TextOverflow.ellipsis,
                              //     softWrap: true,
                              //     style: TextStyle(
                              //         fontFamily: en_font,
                              //         color: AppColor.greyColor,
                              //         fontSize: 16.sp,
                              //         decoration:
                              //             TextDecoration.lineThrough,
                              //         fontWeight: FontWeight.w500),
                              //   ),
                              // ),

                              // options
                              FadeInUp(
                                duration: const Duration(milliseconds: 800),
                                from: 75,
                                child: Column(children: [
                                  // options2 ==> color
                                  if (state.colorsOptions.isNotEmpty)
                                    SizedBox(
                                      height: 50.h,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          for (int i = 0;
                                              i < state.colorsOptions.length;
                                              i++)
                                            InkWell(
                                              onTap: () {
                                                context
                                                    .read<
                                                        ProductDetailesCubit>()
                                                    .changeSelectedOption(i,
                                                        ProductOptions.color);
                                              },
                                              child: Stack(
                                                children: [
                                                  if (state.colorsOptions[i]
                                                          .id ==
                                                      state.selectedColor!.id)
                                                    Center(
                                                      child: Container(
                                                        margin: EdgeInsets.only(
                                                            left: 4.w),
                                                        width: 35.w,
                                                        height: 35.w,
                                                        decoration: BoxDecoration(
                                                            border: Border.all(
                                                                color: Color(int
                                                                    .parse(state
                                                                        .colorsOptions[
                                                                            i]
                                                                        .name)),
                                                                width: 3),
                                                            shape: BoxShape
                                                                .circle),
                                                      ),
                                                    ),
                                                  Center(
                                                    child: Container(
                                                      margin: EdgeInsets.symmetric(
                                                          horizontal: state
                                                                      .colorsOptions[
                                                                          i]
                                                                      .id ==
                                                                  state
                                                                      .selectedColor!
                                                                      .id
                                                              ? 8.w
                                                              : 4),
                                                      width: state
                                                                  .colorsOptions[
                                                                      i]
                                                                  .id ==
                                                              state
                                                                  .selectedColor!
                                                                  .id
                                                          ? 20.w
                                                          : 30.w,
                                                      height: state
                                                                  .colorsOptions[
                                                                      i]
                                                                  .id ==
                                                              state
                                                                  .selectedColor!
                                                                  .id
                                                          ? 20.w
                                                          : 30.w,
                                                      decoration: BoxDecoration(
                                                          color: Color(
                                                              int.parse(state
                                                                  .colorsOptions[
                                                                      i]
                                                                  .name)),
                                                          shape:
                                                              BoxShape.circle),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  // options1 ==> type
                                  if (state.typeOptions.isNotEmpty)
                                    SizedBox(
                                      height: 45.h,
                                      child: Row(
                                        children: [
                                          for (int i = 0;
                                              i < state.typeOptions.length;
                                              i++)
                                            InkWell(
                                              onTap: () {
                                                context
                                                    .read<
                                                        ProductDetailesCubit>()
                                                    .changeSelectedOption(
                                                        i, ProductOptions.type);
                                              },
                                              child: Container(
                                                  margin: EdgeInsets.symmetric(
                                                      horizontal: 4.w),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 16.w),
                                                  height: 35.h,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      color: state
                                                                  .typeOptions[
                                                                      i]
                                                                  .id ==
                                                              state
                                                                  .selectedType!
                                                                  .id
                                                          ? AppColor.color2
                                                          : AppColor
                                                              .backgroundColor,
                                                      border: Border.all(
                                                        color: AppColor
                                                            .greyColor
                                                            .withOpacity(0.5),
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15.r)),
                                                  child: Text(
                                                    state.typeOptions[i].name,
                                                    style: TextStyle(
                                                        color: state
                                                                    .typeOptions[
                                                                        i]
                                                                    .id ==
                                                                state
                                                                    .selectedType!
                                                                    .id
                                                            ? Colors.white
                                                            : AppColor
                                                                .primaryColor,
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  )),
                                            ),
                                        ],
                                      ),
                                    ),

                                  if (state.sizeOptions.isNotEmpty)
                                    // options3 ==> Size
                                    SizedBox(
                                        height: 45.h,
                                        child: Row(
                                          children: [
                                            for (int i = 0;
                                                i < state.sizeOptions.length;
                                                i++)
                                              InkWell(
                                                onTap: () {
                                                  context
                                                      .read<
                                                          ProductDetailesCubit>()
                                                      .changeSelectedOption(i,
                                                          ProductOptions.size);
                                                },
                                                child: Container(
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 4.w),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 16.w),
                                                    height: 35.h,
                                                    decoration: BoxDecoration(
                                                        color: state
                                                                    .sizeOptions[
                                                                        i]
                                                                    .id ==
                                                                state
                                                                    .selectedsize!
                                                                    .id
                                                            ? AppColor.color2
                                                            : AppColor
                                                                .backgroundColor,
                                                        border: Border.all(
                                                          color: AppColor
                                                              .greyColor
                                                              .withOpacity(0.5),
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    15.r)),
                                                    child: Center(
                                                      child: Text(
                                                        state.sizeOptions[i]
                                                            .name,
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                            color: state
                                                                        .sizeOptions[
                                                                            i]
                                                                        .id ==
                                                                    state
                                                                        .selectedsize!
                                                                        .id
                                                                ? Colors.white
                                                                : AppColor
                                                                    .primaryColor,
                                                            fontSize: 14.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                    )),
                                              ),
                                          ],
                                        ))
                                ]),
                              ),

                              SizedBox(height: 16.h),
                              // description
                              FadeInUp(
                                duration: const Duration(milliseconds: 800),
                                from: 100,
                                child: SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.9,
                                  child: Text(
                                    state.product.description,
                                    style: TextStyle(
                                        color: AppColor.greyColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ),
                              ),
                              SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.1)
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    )),
                  ),
                  // buttom product detail
                  BlocBuilder<CartCubit, CartState>(
                    builder: (context, cartState) {
                      return Positioned(
                        bottom: 0,
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          padding: EdgeInsets.symmetric(
                              vertical: 12.h, horizontal: 16.w),
                          decoration: const BoxDecoration(color: Colors.white),
                          child: FadeInRight(
                            duration: const Duration(milliseconds: 800),
                            from: 50,
                            child: FutureBuilder(
                                future: context
                                    .read<CartCubit>()
                                    .getCartItemForProduct(state.product),
                                builder: (context, item) {
                                  // if (item.hasData) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      // add to cart button

                                      Expanded(
                                          // width: MediaQuery.of(context).size.width * 0.4,
                                          child: MyButton(
                                        color: AppColor.color2,
                                        textColor: Colors.white,
                                        title: "أضافة للسلة",
                                        onTap: () {
                                          if (!item.hasData) {
                                            addToCart(state.product, context);
                                          } else {
                                            context
                                                .read<CartCubit>()
                                                .updateCount(item.data!, true);
                                          }
                                        },
                                      )),
                                      SizedBox(width: 8.w),

                                      // + 99 -
                                      SizedBox(
                                          // width: MediaQuery.of(context).size.width * 0.4,
                                          child: IncDecCartItem(
                                              item: item.hasData
                                                  ? item.data
                                                  : null,
                                              product: state.product)),
                                    ],
                                  );
                                  // } else {
                                  //   return const SizedBox.shrink();
                                  // }
                                }),
                          ),
                        ),
                      );
                    },
                  )
                ],
              );
            } else {
              return const Center(
                child: EmptyText(txt: "المنتج غير موجود"),
              );
            }
          },
        ),
      ),
    );
  }
}
