import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/core/theme/app_color.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';

import '../../../controller/designer/cubit/designer_cubit.dart';
import '../../../controller/designer/cubit/designer_state.dart';
import '../../../core/widgets/loader.dart';
import '../../../core/widgets/my_button.dart';

class CreateItemForCart extends StatelessWidget {
  const CreateItemForCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: myAppBar(title: "أضافة للسلة"),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: BlocBuilder<DesignerCubit, DesignerState>(
            builder: (context, state) {
              return Column(
                children: [
                  // choose logo button
                  FadeInUp(
                    from: 25,
                    child: Container(
                      height: 50.h,
                      margin: EdgeInsets.all(3.w),
                      padding: EdgeInsets.symmetric(horizontal: 8.h),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: AppColor.secondryColor, width: 2),
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(9.r)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "أختر اللوغو الخاص بك :",
                            style: TextStyle(
                                color: AppColor.secondryColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  // logos
                  FadeInUp(
                      from: 50,
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              // controller.showMyButtomSheet(context);
                              context.read<DesignerCubit>().createLogo(context);
                              // end bottom sheet
                            },
                            child: Container(
                              padding: EdgeInsets.all(5.w),
                              height: MediaQuery.of(context).size.height * 0.2,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 1,
                                      color: AppColor.color1.withOpacity(0.5))),
                              margin: EdgeInsets.all(5.w),
                              width: MediaQuery.of(context).size.width * 0.16,
                              child: Icon(Icons.add,
                                  size: 30.sp, color: AppColor.color1),
                            ),
                          ),
                          for (int i = 0; i < state.logos.length; i++)
                            Stack(
                              children: [
                                InkWell(
                                  onTap: () {
                                    context
                                        .read<DesignerCubit>()
                                        .chooseLogo(context, index: i);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(5.w),
                                    height: MediaQuery.of(context).size.height *
                                        0.2,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1,
                                            color: AppColor.primaryColor
                                                .withOpacity(0.3))),
                                    margin: EdgeInsets.all(5.w),
                                    width:
                                        MediaQuery.of(context).size.width * 0.2,
                                    child: Column(
                                      children: [
                                        Image.file(
                                          state.logos[i].file,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.15,
                                        ),
                                        SizedBox(height: 8.h),
                                        Text(
                                          maxLines: 1,
                                          state.logos[i].size != null
                                              ? state.logos[i].size!.name
                                              : "",
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.primaryColor),
                                        ),
                                        SizedBox(height: 4.h),
                                        Text(
                                          maxLines: 1,
                                          state.logos[i].type != null
                                              ? state.logos[i].type!.name
                                              : "",
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.primaryColor),
                                        ),
                                        SizedBox(height: 8.h),
                                        Icon(
                                          Icons.double_arrow_outlined,
                                          color: AppColor.color2,
                                          size: 30.sp,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                    top: 0.h,
                                    right: 0.w,
                                    child: InkWell(
                                      onTap: () {
                                        context
                                            .read<DesignerCubit>()
                                            .deleteLogo(i);
                                      },
                                      child: Container(
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.red),
                                        child: Icon(
                                          Icons.remove,
                                          color: Colors.white,
                                          size: 20.sp,
                                        ),
                                      ),
                                    ))
                              ],
                            )
                        ],
                      )),

                  SizedBox(height: 16.h),

                  Divider(color: AppColor.primaryColor.withOpacity(0.1)),
                  SizedBox(height: 16.h),
                  // choose design button
                  FadeInUp(
                    from: 100,
                    child: Container(
                      height: 50.h,
                      margin: EdgeInsets.all(3.w),
                      padding: EdgeInsets.symmetric(horizontal: 8.h),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: AppColor.secondryColor, width: 2),
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(9.r)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "أختر التصاميم الخاصة بك :",
                            style: TextStyle(
                                color: AppColor.secondryColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                  //
                  SizedBox(height: 24.h),
                  // image Make Space

                  // choose image fro products
                  FadeInUp(
                    from: 120,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            context.read<DesignerCubit>().createDesign(context);
                          },
                          child: Container(
                            padding: EdgeInsets.all(5.w),
                            height: MediaQuery.of(context).size.width * 0.16,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    width: 1,
                                    color: AppColor.primaryColor
                                        .withOpacity(0.5))),
                            margin: EdgeInsets.all(5.w),
                            width: MediaQuery.of(context).size.width * 0.16,
                            child: Icon(Icons.add,
                                size: 30.sp, color: AppColor.primaryColor),
                          ),
                        ),
                        for (int i = 0; i < state.designes.length; i++)
                          Stack(
                            children: [
                              Container(
                                padding: EdgeInsets.all(5.w),
                                height:
                                    MediaQuery.of(context).size.width * 0.16,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: AppColor.primaryColor
                                            .withOpacity(0.3))),
                                margin: EdgeInsets.all(5.w),
                                width: MediaQuery.of(context).size.width * 0.16,
                                child: Image.file(state.designes[i]),
                              ),
                              Positioned(
                                  top: 0.h,
                                  right: 0.w,
                                  child: InkWell(
                                    onTap: () {
                                      context
                                          .read<DesignerCubit>()
                                          .deleteDesign(i);
                                    },
                                    child: Container(
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.red),
                                      child: Icon(
                                        Icons.remove,
                                        color: Colors.white,
                                        size: 20.sp,
                                      ),
                                    ),
                                  ))
                            ],
                          )
                      ],
                    ),
                  ),
                  SizedBox(height: 64.h),
                  // save design
                  FadeInUp(
                    from: 130,
                    child: SizedBox(
                      child: state.saveLoader
                          ? loader(color: AppColor.color2)
                          : MyButton(
                              color: AppColor.color2,
                              textColor: Colors.white,
                              title: "أضافة التصاميم الى السلة",
                              onTap: () {
                                if (state.productSelected != null) {
                                  if (state.designes.isNotEmpty) {
                                    if (state.logos.isNotEmpty) {
                                      context.read<CartCubit>().addItem(context,
                                          product: state.productSelected!,
                                          count: 1,
                                          designImages: state.designes,
                                          iconImages: state.logos);
                                    } else {
                                      mySnackBar(
                                          context: context,
                                          title: "الملصقات غير موجودة",
                                          body: "");
                                    }
                                  } else {
                                    mySnackBar(
                                        context: context,
                                        title: "التصاميم غير موجودة",
                                        body: "");
                                  }
                                } else {
                                  mySnackBar(
                                      context: context,
                                      title: "المنتج غير موجود",
                                      body: "");
                                }
                                // context
                                //     .read<DesignerCubit>()
                                //     .createNewItemCart();
                              }),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  // // designs
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
