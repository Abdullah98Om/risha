import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/media_query.dart';
// import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import '../../core/theme/app_color.dart';

// mySnackBar(
//     {required String title,
//     required String body,
//     ContentType type = ContentType.success,
//     required context,
//     IconData icon = Icons.notifications_active_outlined,
//     Color colorText = AppColor.primaryColorShade,
//     Color color = AppColor.secondryColor}) {
//   final SnackBar snackBar = SnackBar(
//     elevation: 0,
//     showCloseIcon: true,
//     behavior: SnackBarBehavior.floating,
//     backgroundColor: Colors.transparent,
//     content: AwesomeSnackbarContent(
//       title: title,
//       message: body,
//       contentType: type,
//       color: color,
//       // titleTextStyle: TextStyle(color: colorText),
//     ),
//   );

//   ScaffoldMessenger.of(context)
//     ..hideCurrentSnackBar()
//     ..showSnackBar(
//       snackBar,
//     );
// }

void mySnackBar({
  required BuildContext context,
  required String title,
  required String body,
  IconData icon = Icons.notifications_active_outlined,
  Color textColor = Colors.white,
  Color backgroundColor = AppColor.primaryColor,
}) {
  final snackBar = SnackBar(
    elevation: 0,
    behavior: SnackBarBehavior.floating,
    backgroundColor: Colors.transparent,
    showCloseIcon: false,
    closeIconColor: backgroundColor,
    duration: const Duration(seconds: 3),
    content: Container(
      width: appWidth(context),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: backgroundColor.withOpacity(0.3),
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: textColor, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                body != ""
                    ? Text(
                        body,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                          color: textColor.withOpacity(0.9),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}
