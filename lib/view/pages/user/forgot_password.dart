import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/utility/app_image_url.dart';
import '../../../core/widgets/back_icon_widget.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/utility/constant.dart';
import '../../../core/widgets/my_button.dart';
import '../../widgets/my_text_field.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                decoration: BoxDecoration(gradient: linearGradient1),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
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
                      "نسيت كلمة المرور ..",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w900),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "استعد حسابك اذا كنت نسيت كلمة المرور ..",
                      maxLines: 1,
                      style: TextStyle(
                          color: AppColor.greyColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),

              const BackIconWidget(),
            ],
          ),
          // Form
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(children: [
              SizedBox(height: 16.h),
              // Email
              MyTextFieldWithTitle(
                  title: "البريد الألكتروني",
                  onSubmitted: (p1) {},
                  validator: (p0) {},
                  hintText: "أدخل البريد الألكتروني الخاص بحسابك ..",
                  onChanged: (p0) {},
                  keyboardType: TextInputType.emailAddress,
                  icon: Icons.email,
                  textEditingController: TextEditingController()),

              SizedBox(height: 32.h),

              // login Button
              MyButton(
                title: "أرسال و متابعة",
                onTap: () {
                  // myDilog(
                  //     confirmf: () {
                  //       Get.back();
                  //       Get.back();
                  //     },
                  //     confirmText: "تم",
                  //     title: "راجع بريدك الألكتروني",
                  //     middleText:
                  //         "أذهب الى بريدك الألكتروني لاستعادة كلمة مرور حسابك.");
                },
              ),
              SizedBox(height: 16.h),
            ]),
          )
        ],
      ),
    );
  }
}
