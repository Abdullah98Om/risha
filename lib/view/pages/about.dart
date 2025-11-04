import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/app_image_url.dart';
import 'package:risha/core/widgets/back_icon_widget.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/app_color.dart';
import '../../core/widgets/my_button.dart';
import '../../core/utility/app_info.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        child: Stack(
          children: [
            ListView(
              children: [
                // logo
                SizedBox(height: 64.h),
                FadeInLeft(
                  duration: const Duration(milliseconds: 600),
                  child: Container(
                    width: 200.0.w,
                    height: 200.0.h,
                    padding: EdgeInsets.all(16.w),
                    // margin: EdgeInsets.only(top: 24.0.h),
                    clipBehavior: Clip.antiAlias,
                    decoration: const BoxDecoration(
                      color: AppColor.backgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: FadeIn(
                        delay: const Duration(milliseconds: 500),
                        child: Image.asset(AppImageUrl.logo2)),
                  ),
                ),
                SizedBox(height: 48.h),

                // description
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: FadeInRight(
                    delay: const Duration(milliseconds: 300),
                    child: Text(
                      appAbout,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),

                Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Center(
                        child: FadeInUp(
                      delay: const Duration(milliseconds: 300),
                      child: MyButton(
                          onTap: () async {
                            // myDilog(
                            //     confirmf: () async {
                            //       Get.back();
                            try {
                              await launchUrl(Uri.parse(appLink));
                            } catch (e) {
                              mySnackBar(
                                  icon: Icons.link_off,
                                  backgroundColor: Colors.amber,
                                  // ignore: use_build_context_synchronously
                                  context: context,
                                  title: "حدث خطأ",
                                  body: "لا يمكن الأنتقال الى Whats App");
                            }
                            // },
                            // confirmText: "الأنتقال الى واتساب",
                            // title: "تواصل معنا",
                            // middleText:
                            //     "هل تريد الأنتقال الى واتساب للتواصل معنا ؟");
                          },
                          title: "تواصل معنا",
                          color: AppColor.color2,
                          height: 60.h),
                    ))),
                SizedBox(height: 40.h),
              ],
            ),

            // back button
            const BackIconWidget()
          ],
        ),
      ),
    );
  }
}
