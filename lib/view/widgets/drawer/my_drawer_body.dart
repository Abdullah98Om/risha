import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/routers/routers_name.dart';

import '../../../core/theme/app_color.dart';
import '../../../core/utility/app_image_url.dart';

class MyDrawerBody extends StatelessWidget {
  const MyDrawerBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListTileTheme(
        textColor: Colors.white,
        iconColor: Colors.white,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            // user image or App icon (when no login)
            Container(
                width: 128.0.w,
                height: 128.0.w,
                padding: EdgeInsets.all(10.w),
                margin: EdgeInsets.only(
                  top: 24.0.h,
                  bottom: 48.0.w,
                ),
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  color: AppColor.primaryColor, // black26
                  shape: BoxShape.circle,
                ),
                child: Image.asset(AppImageUrl.logoWhite, fit: BoxFit.contain)),
            ListTile(
              onTap: () {
                // context.read<ProfileCubit>().getUser();
                Navigator.pushNamed(context, RoutesName.myProfile);
              },
              leading: Icon(Icons.person, size: 24.sp),
              title: Text(
                'الحساب',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),

            ListTile(
              onTap: () {
                Navigator.pushNamed(context, RoutesName.myOrders);
                // Get.toNamed("/${MyPages.myOrders}");
              },
              leading: Icon(Icons.shop, size: 24.sp),
              title: Text(
                'طلباتي',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pushNamed(context, RoutesName.productsPage);
                // Get.toNamed("/${MyPages.productsPage}");
              },
              leading: Icon(Icons.shop, size: 24.sp),
              title: Text(
                'المنتجات',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pushNamed(context, RoutesName.myCommunity);
                // Get.toNamed("/${MyPages.myCommunity}");
              },
              leading: Icon(Icons.people, size: 24.sp),
              title: Text(
                'مجتمعنا',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
            // about
            ListTile(
              onTap: () {
                Navigator.pushNamed(context, RoutesName.about);
                // Get.toNamed("/${MyPages.about}");
              },
              leading: Icon(
                Icons.info,
                size: 24.sp,
              ),
              title: Text(
                'حول التطبيق',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
            // Contact us
            ListTile(
              onTap: () {},
              leading: Icon(
                Icons.link_outlined,
                size: 24.sp,
              ),
              title: Text(
                'تواصل معنا',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
            // exit
            ListTile(
              onTap: () {
                SystemNavigator.pop();
              },
              leading: Icon(
                Icons.exit_to_app,
                size: 24.sp,
              ),
              title: Text(
                'خروج من التطبيق',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
            // const Spacer(),
            //
            // DefaultTextStyle(
            //   style: TextStyle(
            //     fontSize: 12.sp,
            //     color: Colors.white54,
            //   ),
            //   child: Container(
            //     margin: EdgeInsets.symmetric(vertical: 16.h),
            //     child: const Text('Terms of Service | Privacy Policy'),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
