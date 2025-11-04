import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/app_toast.dart';
import 'package:risha/core/utility/show_image.dart';
import 'package:risha/model/community/community_model.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/my_button.dart';
import '../../../../core/widgets/my_network_image.dart';

class CommunityCard extends StatelessWidget {
  final CommunityModel community;
  const CommunityCard({super.key, required this.community});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.h),
        padding: EdgeInsets.symmetric(vertical: 5.h),
        decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  offset: const Offset(0, 4),
                  color: Colors.grey.withOpacity(0.05),
                  blurRadius: 8)
            ],
            borderRadius: BorderRadius.circular(15.r)),
        child: Row(
          children: [
            SizedBox(width: 8.w),
            // image
            InkWell(
              onTap: () {
                showImage(
                    context: context,
                    title: community.title,
                    image: community.image);
              },
              child: Container(
                height: MediaQuery.of(context).size.width * 0.3,
                width: MediaQuery.of(context).size.width * 0.3,
                // height: Responsive.heightScreen(context) * 0.27,
                decoration: BoxDecoration(
                    color: AppColor.backgroundColor,
                    borderRadius: BorderRadius.circular(15.r)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15.r),
                  child:
                      MyNetworkImage(url: community.image, fit: BoxFit.contain),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Container(
                // height: Responsive.heightScreen(context) * 0.27,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15.r)),
                padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 5.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 8.h),
                    //  community title
                    Text(
                      community.title,
                      maxLines: 2,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold),
                    ),
                    // community detailes
                    Text(
                      community.description,
                      maxLines: 4,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: AppColor.secondryColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 16.h),
                    Center(
                      child: SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.33,
                          child: MyButton(
                              color: AppColor.color2,
                              icon: Icons.link,
                              textColor: Colors.white,
                              title: "ذهاب",
                              height: 35.h,
                              onTap: () async {
                                if (!await launchUrl(
                                    Uri.parse(community.link))) {
                                  AppToast.show(message: "خطأ في الرابط.");
                                }
                              })),
                    ),
                    // + 99 -
                    // const IncDecCartItem(),
                    SizedBox(height: 4.h),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
