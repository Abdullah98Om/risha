import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/section/cubit/section_cubit.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';

import '../../widgets/product/products_of_section_part.dart';

class ProductsOfSection extends StatelessWidget {
  const ProductsOfSection({super.key});

  @override
  Widget build(BuildContext context) {
    final sectionState = context.read<SectionCubit>().state;
    return Scaffold(
      appBar: sectionState is SectionLoadedState
          ? myAppBar(title: sectionState.selectSection.name)
          : myAppBar(title: "القسم"),
      body: Padding(
        padding:
            EdgeInsets.only(left: 16.w, right: 16.w, top: 24.w, bottom: 16.h),
        child: sectionState is SectionLoadedState
            ? ProductsOfSectionPart(selectedSection: sectionState.selectSection)
            : const Center(child: EmptyText(txt: "لا توجد منتجات")),
      ),
    );
  }
}
