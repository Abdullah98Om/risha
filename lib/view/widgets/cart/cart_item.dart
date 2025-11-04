import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/app_image_url.dart';
import 'package:risha/core/utility/converter.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/utility/constant.dart';
import '../../../core/widgets/my_network_image.dart';
import '../../../model/local/cart/cart_item_model.dart';
import '../product/inc_dec_cart_item.dart';

class CartItem extends StatelessWidget {
  final CartItemModel cartItem;
  final int index;
  final bool canClicked;
  const CartItem(
      {super.key,
      required this.cartItem,
      this.canClicked = true,
      required this.index});

  @override
  Widget build(BuildContext context) {
    // final currentState = context.read<CartCubit>().state as CartLoadedState;
    return InkWell(
      onTap: () {
        if (canClicked) {
          // context.read<CartCubit>().getAllItemLogos(index);
          context.read<CartCubit>().selecteItemCart(index);

          Navigator.pushNamed(
            context, RoutesName.cartItem,
            // arguments: cartItem
          );
        }
      },
      child: Stack(
        children: [
          Container(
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
                  height: MediaQuery.of(context).size.width * 0.2,
                  width: MediaQuery.of(context).size.width * 0.2,
                  // height: Responsive.heightScreen(context) * 0.27,
                  padding: EdgeInsets.all(16.w),
                  decoration: const BoxDecoration(
                      color: AppColor.backgroundColor, shape: BoxShape.circle),
                  child: ClipOval(
                    child: cartItem.product != null
                        ? MyNetworkImage(
                            url: cartItem.product!.images.first.image,
                            fit: BoxFit.contain)
                        : Image.asset(AppImageUrl.logo, fit: BoxFit.contain),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    // height: Responsive.heightScreen(context) * 0.27,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15.r)),
                    padding:
                        EdgeInsets.symmetric(horizontal: 7.w, vertical: 5.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 8.h),
                        // product name
                        Text(
                          cartItem.product != null
                              ? cartItem.product!.name
                              : "---",
                          maxLines: 1,
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: AppColor.primaryColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold),
                        ),
                        // count item
                        // Row(
                        //   crossAxisAlignment: CrossAxisAlignment.center,
                        //   children: [
                        //     Text(
                        //       "x${cartItem.count}",
                        //       // cartItem.product != null
                        //       //     ? cartItem.product!.available
                        //       //         ? cartItem.product!.section.name
                        //       //         : "غير متوفر الآن"
                        //       //     : "----",
                        //       maxLines: 1,
                        //       softWrap: true,
                        //       overflow: TextOverflow.ellipsis,
                        //       style: TextStyle(
                        //           color: AppColor.color2,
                        //           fontSize: 14.sp,
                        //           fontWeight: FontWeight.bold),
                        //     ),
                        //   ],
                        // ),
                        SizedBox(height: 8.h),
                        // price
                        Text(
                          convertPrice(cartItem.product != null
                              ? cartItem.product!.priceItem(cartItem.count)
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
                        SizedBox(height: 8.h),
                        // BlocBuilder<CartCubit, CartState>(
                        //   builder: (context, stateProductDetailesCubit) {
                        //     final currentState = stateProductDetailesCubit
                        //         as ProductDetailesInitial;
                        //     return SizedBox(
                        //       width: MediaQuery.sizeOf(context).width * 0.4,
                        //       child:
                        //           IncDecCartItem(product: currentState.product),
                        //     );
                        //   },
                        // ),
                        SizedBox(height: 16.h),
                        // + 99 -
                        if (cartItem.product != null)
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.5,
                            child: IncDecCartItem(
                              item: cartItem,
                              product: cartItem.product!,
                            ),
                          ),
                        SizedBox(height: 4.h),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Positioned(
              top: 20.h,
              left: 16.w,
              child: Icon(
                Icons.arrow_back_ios,
                color: AppColor.greyColor,
                size: 25.sp,
                textDirection: TextDirection.ltr,
              ))
        ],
      ),
    );
  }
}
