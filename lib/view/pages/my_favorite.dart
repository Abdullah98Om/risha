import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/responsive/responsive.dart';
import '../widgets/product/all_products_part.dart';

class MyFavorite extends StatelessWidget {
  const MyFavorite({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 24.w,
          bottom: Responsive.isMobile(context) ? 100.h : 130.h),
      child: const AllProducts(),
    );
  }
}
