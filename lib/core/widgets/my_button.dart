import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_color.dart';

class MyButton extends StatelessWidget {
  final String title;
  final double height;
  final VoidCallback onTap;
  final Color color, textColor;
  final bool outline;
  final IconData? icon;
  const MyButton(
      {super.key,
      required this.title,
      required this.onTap,
      this.color = AppColor.primaryColor,
      this.height = 60,
      this.outline = false,
      this.textColor = Colors.white,
      this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height.h,
        margin: EdgeInsets.all(3.w),
        padding: EdgeInsets.symmetric(horizontal: 8.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
            border: Border.all(
                color: outline ? color : Colors.transparent,
                width: outline ? 3 : 0),
            color: outline ? Colors.transparent : color,
            borderRadius: BorderRadius.circular(30.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                  color: outline ? color : textColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600),
            ),
            if (icon != null) SizedBox(width: 5.w),
            if (icon != null)
              Icon(
                icon,
                color: outline ? color : textColor,
                size: 27.sp,
              ),
          ],
        ),
      ),
    );
  }
}
