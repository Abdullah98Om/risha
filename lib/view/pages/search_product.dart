import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/app_toast.dart';
import 'package:risha/view/widgets/my_text_field.dart';
import 'package:risha/view/widgets/product/products_search.dart';

import '../../controller/product/product/product_search/product_search_cubit.dart';

class SearchProduct extends StatelessWidget {
  const SearchProduct({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding:
              EdgeInsets.only(right: 16.w, left: 16.w, top: 16.w, bottom: 8.w),
          child: MyTextFieldWithTitle(
            textEditingController:
                context.read<ProductSearchCubit>().textEditingController,
            onSubmitted: (p1) {
              print("object");
              if (p1 != "") {
                context
                    .read<ProductSearchCubit>()
                    .fetchProduct(isRefresh: true);
              } else {
                AppToast.show(message: "أدخل اسم المنتج", time: 2);
              }
            },
            validator: (p0) {},
            errorValid: true,
            hintText: "أدخل أسم المنتج .",
            onChanged: (p0) {},
            icon: Icons.search,
            textInputAction: TextInputAction.search,
          ),
        ),
        // SizedBox(height: 8.h),
        Expanded(
            child: Padding(
          padding: EdgeInsets.all(16.w),
          child: const ProductsSearch(),
        )),
        SizedBox(height: 64.h),
      ],
    );
  }
}
