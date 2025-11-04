import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/section/cubit/section_cubit.dart';
import 'package:risha/core/responsive/responsive.dart';

import '../widgets/section/section_xl_widget.dart';

class SectionsPage extends StatelessWidget {
  const SectionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 16.w,
            bottom: Responsive.isMobile(context) ? 100.h : 130.h),
        child: BlocConsumer<SectionCubit, SectionState>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            if (state is SectionLoadedState) {
              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // عدد الأعمدة
                  crossAxisSpacing: 16.w, // المسافة بين الأعمدة
                  mainAxisSpacing: 16.h, // المسافة بين الصفوف
                  mainAxisExtent: MediaQuery.sizeOf(context).height.h *
                      0.1, // التحكم في ارتفاع العنصر
                ),
                itemCount: state.allSections.length,
                itemBuilder: (context, index) {
                  return FadeInUp(
                      duration: const Duration(milliseconds: 800),
                      from: (20 * index.toDouble()) + 20,
                      child: SectionXlWidget(
                          sectionModel: state.allSections[index]));
                },
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ));
  }
}
