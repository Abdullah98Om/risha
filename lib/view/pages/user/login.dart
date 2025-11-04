import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/app_image_url.dart';
import 'package:risha/core/utility/constant.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import '../../../core/widgets/back_icon_widget.dart';
import '../../../core/theme/app_color.dart';
import 'widgets/login_form.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NoAppBar(),
      backgroundColor: AppColor.backgroundColor,
      body: ListView(
        children: [
          Stack(
            children: [
              // Positioned.fill(child: Container(color: Colors.black)),
              // cover
              Container(
                width: MediaQuery.sizeOf(context).width,
                // height: MediaQuery.sizeOf(context).height * 0.3,
                padding: EdgeInsets.all(16.h),
                decoration: const BoxDecoration(gradient: linearGradient1),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.all(10.w),
                        width: 130.0.w,
                        height: 130.0.w,
                        margin: EdgeInsets.only(
                          top: 24.0.h,
                          bottom: 48.0.w,
                        ),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                            color: AppColor.primaryColor,
                            shape: BoxShape.circle,
                            boxShadow: [productShadow]),
                        child: Image.asset(AppImageUrl.logoWhite,
                            fit: BoxFit.contain),
                      ),
                    ),
                    // SizedBox(height: MediaQuery.sizeOf(context).height * 0.15),
                    Text(
                      "تسجيل دخول لحسابك ..",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w900),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "سجل دخولك الآن الى حسابك ..",
                      style: TextStyle(
                          color: AppColor.greyColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),

              if (Navigator.canPop(context)) const BackIconWidget(),
            ],
          ),
          // Form
          const LoginForm()
        ],
      ),
    );
  }
}
