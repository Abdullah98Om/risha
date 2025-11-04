import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/controller/cart/cubit/cart_state.dart';
import 'package:risha/core/utility/constant.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/core/widgets/my_button.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';

import '../../../core/theme/app_color.dart';
import '../../widgets/cart/cart_item.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: myAppBar(
          title: "السلة",
          icon: InkWell(
            onTap: () {
              context.read<CartCubit>().clearCart();
              // context.read<CartCubit>().loadCart();
            },
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: Icon(
                Icons.delete,
                color: Colors.white,
                size: 26.sp,
              ),
            ),
          )),
      body: Stack(
        children: [
          Column(
            children: [
              RefreshIndicator(
                backgroundColor: AppColor.primaryColor,
                color: Colors.white,
                onRefresh: () async {
                  context.read<CartCubit>().loadCart();
                },
                child: SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.76,
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: BlocBuilder<CartCubit, CartState>(
                      builder: (context, state) {
                        if (state is CartLoadingState) {
                          return loader();
                        } else if (state is CartLoadedState) {
                          return state.items.isNotEmpty
                              ? ListView.builder(
                                  itemCount: state.items.length,
                                  itemBuilder: (context, index) {
                                    return FadeInUp(
                                        duration:
                                            const Duration(milliseconds: 700),
                                        from: (25 * index.toDouble()) + 25,
                                        child: CartItem(
                                            index: index,
                                            cartItem: state.items[index]));
                                  },
                                )
                              : const Center(
                                  child: EmptyText(txt: "السلة فارغة"));
                        } else if (state is CartErrorState) {
                          return const Center(child: Text("السلة فارغة"));
                        } else {
                          return const Center(
                              child: EmptyText(txt: "السلة فارغة"));
                        }
                      },
                    ),
                  ),
                ),
              ),
              const Spacer()
              // SizedBox(height: MediaQuery.sizeOf(context).height * 0.05)
            ],
          ),
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              return Positioned(
                  bottom: 0,
                  child: state is CartLoadedState && state.items.isNotEmpty
                      ? Container(
                          width: MediaQuery.sizeOf(context).width,
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 16.h),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(30.r),
                                  topRight: Radius.circular(30.r))),
                          child: FadeInRight(
                            duration: const Duration(milliseconds: 400),
                            from: 100,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                SizedBox(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.4,
                                    child: MyButton(
                                        title: "أكمال الطلب",
                                        color: AppColor.color2,
                                        textColor: Colors.white,
                                        onTap: () {
                                          Navigator.pushNamed(context,
                                              RoutesName.orderInfoForm);
                                          // Get.toNamed("/${MyPages.orderInfoForm}");
                                        })),
                                const Spacer(),
                                Container(
                                  height: 60.h,
                                  width: MediaQuery.sizeOf(context).width * 0.5,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: AppColor.backgroundColor,
                                      borderRadius:
                                          BorderRadius.circular(30.r)),
                                  child: Text(
                                    convertPrice(state.cartPrice),
                                    maxLines: 2,
                                    textDirection: TextDirection.ltr,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: true,
                                    style: TextStyle(
                                        color: AppColor.color2,
                                        fontSize: 20.sp,
                                        fontFamily: enFont,
                                        fontWeight: FontWeight.bold),
                                  ),
                                )
                              ],
                            ),
                          ))
                      : const SizedBox.shrink());
            },
          )
        ],
      ),
    );
  }
}
