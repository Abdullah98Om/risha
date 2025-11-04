import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_color.dart';

class TitleSection extends StatelessWidget {
  final VoidCallback? onTap;
  final String mainTitleSection, seconderyTitle;

  const TitleSection(
      {super.key,
      required this.mainTitleSection,
      this.seconderyTitle = "",
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(mainTitleSection,
              style: TextStyle(
                  color: AppColor.primaryColor,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold)),
          if (seconderyTitle != "")
            InkWell(
              onTap: onTap,
              child: Text(seconderyTitle,
                  style: TextStyle(
                      color: AppColor.secondryColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }
}
