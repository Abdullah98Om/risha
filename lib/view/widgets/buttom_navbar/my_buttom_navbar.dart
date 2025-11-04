import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utility/constant.dart';
import 'buttom_navbar_icon.dart';

class MyButtomNavBar extends StatelessWidget {
  final int selectedPage;
  const MyButtomNavBar({super.key, required this.selectedPage});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20.h,
      left: (MediaQuery.sizeOf(context).width -
              MediaQuery.sizeOf(context).width * 0.8) /
          2,
      child: FadeInUp(
        duration: const Duration(milliseconds: 400),
        child: Container(
          height: MediaQuery.sizeOf(context).height * 0.077,
          width: MediaQuery.sizeOf(context).width * 0.8,
          padding: EdgeInsets.all(5.w),
          decoration: BoxDecoration(
              boxShadow: [navbarShadow],
              color: Colors.white,
              borderRadius: BorderRadius.circular(30)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // home
              ButtomNavbarIcon(
                icon: Icons.home_outlined,
                selected: selectedPage == 0,
                size: 38.sp,
                index: 0,
              ),
              // list section
              ButtomNavbarIcon(
                size: 38.sp,
                icon: Icons.list_outlined,
                selected: selectedPage == 1,
                index: 1,
              ),
              // products
              ButtomNavbarIcon(
                size: 38.sp,
                icon: Icons.checkroom,
                selected: selectedPage == 2,
                index: 2,
              ),

              ButtomNavbarIcon(
                size: 38.sp,
                icon: Icons.search,
                selected: selectedPage == 3,
                index: 3,
              )
            ],
          ),
        ),
      ),
    );
  }
}
