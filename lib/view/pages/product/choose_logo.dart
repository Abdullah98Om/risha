import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/media_query.dart';
import 'package:risha/core/widgets/my_dropdown_button.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';

import '../../../controller/designer/cubit/designer_cubit.dart';
import '../../../controller/designer/cubit/designer_state.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/utility/enums.dart';

class ChooseLogo extends StatelessWidget {
  const ChooseLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DesignerCubit>();
    return Scaffold(
        appBar: myAppBar(title: "الملصق"),
        body: Container(
          padding: EdgeInsets.all(16.w),
          height: MediaQuery.sizeOf(context).height * 0.8,
          width: MediaQuery.sizeOf(context).width,
          decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.r),
                  topRight: Radius.circular(30.r))),
          child: BlocBuilder<DesignerCubit, DesignerState>(
            builder: (context, state) {
              return ListView(children: [
                SizedBox(height: 8.h),
                // logo choosed
                Container(
                  padding: EdgeInsets.all(16.w),
                  height: MediaQuery.of(context).size.width * 0.5,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                          width: 1,
                          color: AppColor.primaryColor.withOpacity(0.3))),
                  child: Center(
                      child: cubit.created
                          ? Image.file(state.logoImage!, fit: BoxFit.contain)
                          : state.chooselogo != null
                              ? Image.file(state.logos[state.chooselogo!].file,
                                  fit: BoxFit.contain)
                              : const SizedBox.shrink()),
                ),
                SizedBox(height: 16.h),
                if (state.sizeLogoOptions.isNotEmpty) SizedBox(height: 16.h),
                if (state.sizeLogoOptions.isNotEmpty)
                  SizedBox(
                    width: appWidth(context) * 0.45,
                    child: MyDropdownButton(
                      title: "الحجم",
                      value: state.logos[state.chooselogo!].size,
                      items: state.sizeLogoOptions,
                      getLabel: (itm) => itm!.name,
                      onChanged: (value) {
                        if (value != null) {
                          // cubit.changeSelectedLogoOption(
                          //     value, ProductLogoOptions.size);
                          cubit.changeSelectedLogoOption(state.chooselogo!,
                              value, ProductLogoOptions.size);
                        }
                        // selectedColor = value!;
                      },
                    ),
                  ),

                // options Logo
                // Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,

                //     children: [
                //       //   SIZE logo Options (A4 , A3 , A5 )

                //       // state.sizeLogoOptions.isNotEmpty
                //       //     ? Container(
                //       //         margin: EdgeInsets.symmetric(horizontal: 4.w),
                //       //         padding: EdgeInsets.symmetric(horizontal: 16.w),
                //       //         height: 40.h,
                //       //         decoration: BoxDecoration(
                //       //             // color: Colors.amber,
                //       //             border: Border.all(
                //       //                 color: AppColor.primaryColor, width: 2),
                //       //             borderRadius: BorderRadius.circular(15.r)),
                //       //         child: Center(
                //       //           child:
                //       //               BlocBuilder<DesignerCubit, DesignerState>(
                //       //             builder: (context, state) {
                //       //               return DropdownButton(
                //       //                 // isExpanded: true,
                //       //                 underline: const SizedBox.shrink(),
                //       //                 icon: const Icon(Icons.arrow_drop_down,
                //       //                     color: AppColor.primaryColor),
                //       //                 dropdownColor:
                //       //                     AppColor.primaryOpasityColor,
                //       //                 iconEnabledColor:
                //       //                     AppColor.primaryColorShade,
                //       //                 borderRadius: BorderRadius.circular(20.r),
                //       //                 elevation: 0,
                //       //                 value:
                //       //                     state.logos[state.chooselogo!].size,

                //       //                 items: [
                //       //                   for (int i = 0;
                //       //                       i < state.sizeLogoOptions.length;
                //       //                       i++)
                //       //                     DropdownMenuItem(
                //       //                       value:
                //       //                           state.sizeLogoOptions[i], //s,
                //       //                       child: Center(
                //       //                         child: SizedBox(
                //       //                           width: MediaQuery.of(context)
                //       //                                   .size
                //       //                                   .width *
                //       //                               0.2,
                //       //                           child: Text(
                //       //                             state.sizeLogoOptions[i].name,
                //       //                             textAlign: TextAlign.center,
                //       //                             maxLines: 1,
                //       //                             overflow:
                //       //                                 TextOverflow.ellipsis,
                //       //                             softWrap: true,
                //       //                             style: const TextStyle(
                //       //                                 color:
                //       //                                     AppColor.primaryColor,
                //       //                                 fontWeight:
                //       //                                     FontWeight.w400),
                //       //                           ),
                //       //                         ),
                //       //                       ),
                //       //                     )
                //       //                 ],
                //       //                 onChanged: (value) {
                //       //                   if (value != null) {
                //       //                     // cubit.changeSelectedLogoOption(
                //       //                     //     value, ProductLogoOptions.size);
                //       //                     cubit.changeSelectedLogoOption(
                //       //                         state.chooselogo!,
                //       //                         value,
                //       //                         ProductLogoOptions.size);
                //       //                   }
                //       //                   // selectedColor = value!;
                //       //                 },
                //       //               );
                //       //             },
                //       //           ),
                //       //         ),
                //       //       )
                //       //     : const SizedBox.shrink(),

                //       // // TYPE logo Options (DTF )
                //       // state.typeLogoOptions.isNotEmpty
                //       //     ? Container(
                //       //         margin: EdgeInsets.symmetric(horizontal: 4.w),
                //       //         padding: EdgeInsets.symmetric(horizontal: 16.w),
                //       //         height: 40.h,
                //       //         decoration: BoxDecoration(
                //       //             // color: Colors.amber,
                //       //             border: Border.all(
                //       //                 color: AppColor.primaryColor, width: 2),
                //       //             borderRadius: BorderRadius.circular(15.r)),
                //       //         child: Center(
                //       //           child: DropdownButton(
                //       //             // isExpanded: true,
                //       //             underline: const SizedBox.shrink(),
                //       //             icon: const Icon(Icons.arrow_drop_down,
                //       //                 color: AppColor.primaryColor),
                //       //             dropdownColor: AppColor.primaryOpasityColor,
                //       //             iconEnabledColor: AppColor.primaryColorShade,
                //       //             borderRadius: BorderRadius.circular(20.r),
                //       //             elevation: 0,
                //       //             value: cubit.created
                //       //                 ? state.typeLogoOptions.first
                //       //                 : state.selectedLogoType,
                //       //             items: [
                //       //               for (ProductLogoOptionModel s
                //       //                   in state.typeLogoOptions)
                //       //                 DropdownMenuItem(
                //       //                   value: s,
                //       //                   child: Center(
                //       //                     child: SizedBox(
                //       //                       width: MediaQuery.of(context)
                //       //                               .size
                //       //                               .width *
                //       //                           0.2,
                //       //                       child: Text(
                //       //                         s.name,
                //       //                         textAlign: TextAlign.center,
                //       //                         maxLines: 1,
                //       //                         overflow: TextOverflow.ellipsis,
                //       //                         softWrap: true,
                //       //                         style: const TextStyle(
                //       //                             color: AppColor.primaryColor,
                //       //                             fontWeight: FontWeight.w400),
                //       //                       ),
                //       //                     ),
                //       //                   ),
                //       //                 )
                //       //             ],
                //       //             onChanged: (value) {
                //       //               if (value != null) {
                //       //                 // cubit.changeSelectedLogoOption(
                //       //                 //     value, ProductLogoOptions.type);
                //       //                 cubit.changeSelectedLogoOption(
                //       //                     state.chooselogo!,
                //       //                     value,
                //       //                     ProductLogoOptions.type);
                //       //               }
                //       //               // selectedColor = value!;
                //       //             },
                //       //           ),
                //       //         ),
                //       //       )
                //       //     : const SizedBox.shrink(),
                //     ]),

                if (state.typeLogoOptions.isNotEmpty) SizedBox(height: 16.h),
                if (state.typeLogoOptions.isNotEmpty)
                  MyDropdownButton(
                    title: "نوع الطباعة",
                    value: cubit.created
                        ? state.typeLogoOptions.first
                        : state.selectedLogoType,
                    items: state.typeLogoOptions,
                    getLabel: (itm) => itm!.name,
                    onChanged: (value) {
                      if (value != null) {
                        // cubit.changeSelectedLogoOption(
                        //     value, ProductLogoOptions.size);
                        cubit.changeSelectedLogoOption(
                            state.chooselogo!, value, ProductLogoOptions.type);
                      }
                      // selectedColor = value!;
                    },
                  ),

                SizedBox(height: 24.h),
                // Center(
                //   child: SizedBox(
                //     width: MediaQuery.sizeOf(context).width,
                //     child: MyButton(
                //         title: "حفظ",
                //         color: AppColor.color2,
                //         textColor: Colors.white,
                //         onTap: () {
                //           cubit.saveLogo(context, create: cubit.created);
                //         }),
                //   ),
                // )
              ]);
            },
          ),
        ));
  }
}
