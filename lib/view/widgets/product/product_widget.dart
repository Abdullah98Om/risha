import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/controller/cart/cubit/cart_state.dart';
import 'package:risha/model/product/product_model.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/core/routers/routers_name.dart';
import '../../../controller/product/product_detaile/product_detailes_cubit.dart';
import '../../../core/utility/clipper/curve_clipper.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/utility/constant.dart';
import '../../../core/widgets/my_network_image.dart';
import '../../../model/local/cart/cart_item_model.dart';

// class ProductWidget extends StatelessWidget {
//   final ProductModel product;
//   const ProductWidget({super.key, required this.product});

//   int chooseImage() {
//     return product.images.indexWhere((img) => img.mainImage) != -1
//         ? product.images.indexWhere((img) => img.mainImage)
//         : 0;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         // context.read<ProductCubit>().selectProduct(product);
//         context.read<ProductDetailesCubit>().initalData(product);
//         // ProductDetailesController c = Get.find<ProductDetailesController>();
//         // c.product = product;
//         // c.getOptions();
//         Navigator.pushNamed(context, RoutesName.productDetaile);
//         // Get.toNamed("/${MyPages.productDetaile}");
//       },
//       child: Container(
//         margin: EdgeInsets.only(right: 8.w),
//         decoration: BoxDecoration(
//             boxShadow: [productShadow], color: Colors.transparent),
//         child: ClipPath(
//           clipper: MyCurveClipper2(),
//           child: Container(
//             // height: MediaQuery.sizeOf(context).height * 0.28,
//             width: MediaQuery.sizeOf(context).width * 0.3,
//             // margin: EdgeInsets.only(right: 8.w),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(10.r),
//                   topRight: Radius.circular(10.r)),
//             ),
//             child: Column(
//               children: [
//                 // product image
//                 Container(
//                     height: MediaQuery.sizeOf(context).height * 0.12,
//                     width: double.infinity,
//                     padding: EdgeInsets.all(5.w),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(10.r),
//                           topRight: Radius.circular(10.r)),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(10.r),
//                           topRight: Radius.circular(10.r)),
//                       child: product.images.isNotEmpty
//                           ? MyNetworkImage(
//                               url: product.images[chooseImage()].image,
//                               fit: BoxFit.contain)
//                           : Center(
//                               child: Icon(Icons.image_not_supported_sharp,
//                                   size: 30.sp, color: AppColor.greyColor)),
//                     )
//                     //  Image.asset("$imagesLocationAsset/pro_img.png",
//                     //     fit: BoxFit.contain)
//                     ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.011),
//                 // product name
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 3.w),
//                   child: SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.055,
//                       child: Text(product.name,
//                           textAlign: TextAlign.center,
//                           maxLines: 2,
//                           style: TextStyle(
//                               overflow: TextOverflow.ellipsis,
//                               color: AppColor.primaryColor,
//                               fontSize: 14.sp))),
//                 ),

//                 // product price
//                 Text(convertPrice(product.price),
//                     textAlign: TextAlign.center,
//                     maxLines: 1,
//                     softWrap: true,
//                     textDirection: TextDirection.ltr,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                         color: AppColor.greyColor,
//                         fontFamily: enFont,
//                         decoration: TextDecoration.lineThrough,
//                         fontSize: 11.sp,
//                         fontWeight: FontWeight.bold)),
//                 // product price after discount
//                 Text(convertPrice(product.getPrice()),
//                     textAlign: TextAlign.center,
//                     maxLines: 2,
//                     softWrap: true,
//                     textDirection: TextDirection.ltr,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                         color: AppColor.primaryColor,
//                         fontFamily: enFont,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.bold)),
//                 const Spacer(),
//                 // SizedBox(height: MediaQuery.sizeOf(context).height * 0.015),
//                 // button
//                 ClipPath(
//                   clipper: MyCurveClipperButton(),
//                   child: BlocBuilder<CartCubit, CartState>(
//                     builder: (context, state) {
//                       print("reBuilddddddddddddddddddddddd");
//                       return FutureBuilder(
//                           future: context
//                               .read<CartCubit>()
//                               .getCartItemForProduct(product),
//                           builder: (context, item) {
//                             if (item.hasData) {
//                               return Container(
//                                   alignment: Alignment.center,
//                                   padding: EdgeInsets.only(bottom: 6.h),
//                                   height: MediaQuery.sizeOf(context).height.h *
//                                       0.05,
//                                   width: double.infinity,
//                                   margin: EdgeInsets.symmetric(horizontal: 5.w),
//                                   decoration: BoxDecoration(
//                                       color: item.hasData
//                                           ? AppColor.color2
//                                           : AppColor.backgroundColor),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceAround,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: [
//                                       InkWell(
//                                         onTap: () {
//                                           context
//                                               .read<CartCubit>()
//                                               .updateCount(item.data!, true);
//                                         },
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                               shape: BoxShape.circle,
//                                               border: Border.all(
//                                                   color: AppColor.primaryColor,
//                                                   width: 2.w)),
//                                           child: Icon(
//                                             Icons.add,
//                                             color: AppColor.primaryColor,
//                                             size: 20.sp,
//                                           ),
//                                         ),
//                                       ),
//                                       Text("${item.data!.count}",
//                                           textAlign: TextAlign.center,
//                                           maxLines: 1,
//                                           softWrap: true,
//                                           textDirection: TextDirection.ltr,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyle(
//                                               color: AppColor.primaryColor,
//                                               fontFamily: enFont,
//                                               fontSize: 16.sp,
//                                               fontWeight: FontWeight.bold)),
//                                       InkWell(
//                                         onTap: () {
//                                           context
//                                               .read<CartCubit>()
//                                               .updateCount(item.data!, false);
//                                         },
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                               shape: BoxShape.circle,
//                                               border: Border.all(
//                                                   color: AppColor.primaryColor,
//                                                   width: 2.w)),
//                                           child: Icon(
//                                             Icons.remove,
//                                             color: AppColor.primaryColor,
//                                             size: 20.sp,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ));
//                             } else {
//                               return Container(
//                                   alignment: Alignment.center,
//                                   height: MediaQuery.sizeOf(context).height.h *
//                                       0.05,
//                                   width: double.infinity,
//                                   margin: EdgeInsets.symmetric(horizontal: 5.w),
//                                   decoration: const BoxDecoration(
//                                       color: AppColor.backgroundColor),
//                                   child: Center(
//                                     child: Icon(
//                                       Icons.add,
//                                       color: AppColor.primaryColor,
//                                       size: 26.sp,
//                                     ),
//                                   ));
//                             }
//                           });
//                     },
//                   ),
//                 ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class ProductWidget extends StatelessWidget {
  final ProductModel product;
  const ProductWidget({super.key, required this.product});

  int chooseImage() {
    final index = product.images.indexWhere((img) => img.mainImage);
    return index != -1 ? index : 0;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<ProductDetailesCubit>().initalData(product);
        Navigator.pushNamed(context, RoutesName.productDetaile);
      },
      child: Container(
        margin: EdgeInsets.only(right: 8.w),
        decoration: BoxDecoration(
            boxShadow: [productShadow], color: Colors.transparent),
        child: ClipPath(
          clipper: MyCurveClipper2(),
          child: Container(
            width: 100.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.r),
                  topRight: Radius.circular(10.r)),
            ),
            child: Column(
              children: [
                // Product Image
                Container(
                  height: 120.h,
                  width: double.infinity,
                  padding: EdgeInsets.all(5.w),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10.r),
                        topRight: Radius.circular(10.r)),
                    child: product.images.isNotEmpty
                        ? MyNetworkImage(
                            url: product.images[chooseImage()].image,
                            fit: BoxFit.contain,
                          )
                        : Center(
                            child: Icon(Icons.image_not_supported_sharp,
                                size: 30.sp, color: AppColor.greyColor),
                          ),
                  ),
                ),
                SizedBox(height: 8.h),
                // Product Name
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Text(
                    product.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 4.h),
                // Price & Discount
                Text(
                  convertPrice(product.price),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColor.greyColor,
                      fontFamily: enFont,
                      decoration: product.getPrice() < product.price
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  convertPrice(product.getPrice()),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColor.primaryColor,
                      fontFamily: enFont,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                // Add to Cart Button
                ClipPath(
                  clipper: MyCurveClipperButton(),
                  child: BlocSelector<CartCubit, CartState, CartItemModel?>(
                    selector: (state) => context
                        .read<CartCubit>()
                        .itemsMap[product.id.toString()],
                    builder: (context, item) {
                      print("buillllllllld product widget");
                      final hasItem = item != null;
                      return Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.only(bottom: 5.h),
                        height: 45.h,
                        width: double.infinity,
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        decoration: BoxDecoration(
                          color: hasItem
                              ? AppColor.color2
                              : AppColor.backgroundColor,
                        ),
                        child: hasItem
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  _buildCountButton(
                                    context,
                                    icon: Icons.add,
                                    onTap: () => context
                                        .read<CartCubit>()
                                        .updateCount(item, true),
                                  ),
                                  Text("${item.count}",
                                      style: TextStyle(
                                          color: AppColor.primaryColor,
                                          fontFamily: enFont,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold)),
                                  _buildCountButton(
                                    context,
                                    icon: Icons.remove,
                                    onTap: () => context
                                        .read<CartCubit>()
                                        .updateCount(item, false),
                                  ),
                                ],
                              )
                            : InkWell(
                                // onTap: () =>
                                //     context.read<CartCubit>().addProduct(product),
                                child: Icon(Icons.add,
                                    color: AppColor.primaryColor, size: 26.sp),
                              ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 5.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCountButton(BuildContext context,
      {required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColor.primaryColor, width: 2.w)),
        child: Icon(icon, color: AppColor.primaryColor, size: 20.sp),
      ),
    );
  }
}
