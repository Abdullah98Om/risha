import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lindi_sticker_widget/lindi_sticker_widget.dart';
import 'package:risha/controller/designer/cubit/designer_state.dart';
import 'package:risha/core/theme/app_color.dart';
import 'package:screenshot/screenshot.dart';
import '../../../controller/designer/cubit/designer_cubit.dart';
import '../../../core/widgets/loader.dart';
import '../../../core/widgets/my_button.dart';
import '../../../core/widgets/my_network_image.dart';
import '../../widgets/appbar/my_main_appbar.dart';
import '../../widgets/empty_text_widget.dart';

class CreateDesignForOrder extends StatelessWidget {
  const CreateDesignForOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(title: "أصنع تصميمك"),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: BlocBuilder<DesignerCubit, DesignerState>(
            builder: (context, state) {
              return Column(
                children: [
                  // SizedBox(height: 16.h),
                  // choose logo button
                  FadeInUp(
                    duration: const Duration(milliseconds: 400),
                    from: 25,
                    child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: state.selectedLogoSize != null &&
                                state.selectedLogoType != null
                            ? MyButton(
                                color: AppColor.color2,
                                // outline: true,
                                height: 50,
                                title: "أختر تصميمك من المعرض ",
                                icon: Icons.image,
                                onTap: () {
                                  // controller.showMyButtomSheet(context);
                                  context
                                      .read<DesignerCubit>()
                                      .createLogo(context);
                                  // end bottom sheet
                                })
                            : const Center(
                                child: EmptyText(txt: "لا توجد طبعات الآن"))),
                  ),
                  SizedBox(height: 16.h),
                  // logos
                  FadeInUp(
                      duration: const Duration(milliseconds: 400),
                      from: 25,
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        children: [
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
                                    // height: MediaQuery.of(context).size.width *
                                    //     0.16,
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
                                        const Icon(
                                          Icons.double_arrow_outlined,
                                          color: AppColor.color2,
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

                  SizedBox(height: 8.h),
                  // image Make Space
                  FadeInUp(
                    duration: const Duration(milliseconds: 400),
                    from: 25,
                    child: Container(
                      height: MediaQuery.of(context).size.width * 0.9,
                      width: MediaQuery.of(context).size.width * 0.9,
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                          border: Border.all(width: 1, color: AppColor.color2)),
                      child: state.productSelected!.images.isEmpty
                          ? const Center(
                              child: EmptyText(txt: "لا توجد صورة"),
                            )
                          : Screenshot(
                              controller: context
                                  .read<DesignerCubit>()
                                  .screenshotController,
                              child: Stack(
                                children: [
                                  LindiStickerWidget(
                                    controller: context
                                        .read<DesignerCubit>()
                                        .lindiController,
                                    child: Center(
                                        child: MyNetworkImage(
                                            url: state.mainImage!.image)),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  // choose image fro products
                  FadeInUp(
                    duration: const Duration(milliseconds: 400),
                    from: 25,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        for (int i = 0;
                            i < state.productSelected!.images.length;
                            i++)
                          InkWell(
                            onTap: () {
                              context.read<DesignerCubit>().selectedMainImage(
                                  state.productSelected!.images[i]);
                            },
                            child: Container(
                              padding: EdgeInsets.all(5.w),
                              height: MediaQuery.of(context).size.width * 0.15,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      width:
                                          state.productSelected!.images[i].id ==
                                                  state.mainImage!.id
                                              ? 2
                                              : 1,
                                      color:
                                          state.productSelected!.images[i].id ==
                                                  state.mainImage!.id
                                              ? AppColor.color2
                                              : AppColor.primaryColor
                                                  .withOpacity(0.3))),
                              margin: EdgeInsets.all(5.w),
                              width: MediaQuery.of(context).size.width * 0.15,
                              child: MyNetworkImage(
                                url: state.productSelected!.images[i].image,
                              ),
                            ),
                          )
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  // save design
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    from: 100,
                    child: SizedBox(
                      // width: MediaQuery.of(context).size.width * 0.5,
                      child: state.saveLoader
                          ? loader(color: AppColor.color2)
                          : MyButton(
                              color: AppColor.color2,
                              textColor: Colors.white,
                              title: "حفظ التصميم",
                              onTap: () {
                                context
                                    .read<DesignerCubit>()
                                    .saveImage(context);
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
