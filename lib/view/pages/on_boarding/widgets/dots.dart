import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/theme/app_color.dart';

class BulidDots extends StatelessWidget {
  final int index;
  final int currentPage;
  const BulidDots({super.key, required this.index, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(50.r)),
        color:
            currentPage == index ? AppColor.primaryColor : AppColor.greyColor,
      ),
      margin: EdgeInsets.only(right: 5.w),
      height: 10.w,
      curve: Curves.easeIn,
      width: currentPage == index ? 25.w : 10.w,
    );
  }
}
