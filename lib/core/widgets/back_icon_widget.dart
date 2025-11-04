import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackIconWidget extends StatelessWidget {
  final Color color;
  const BackIconWidget({super.key, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Positioned(
        right: 24.w,
        top: 40.h,
        child: InkWell(
          onTap: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          child: Icon(
            Icons.arrow_back,
            size: 30.sp,
            color: color,
          ),
        ));
  }
}
