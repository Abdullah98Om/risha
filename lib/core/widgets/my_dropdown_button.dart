import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/theme/app_color.dart';
import 'package:risha/core/utility/media_query.dart';

class MyDropdownButton<T> extends StatelessWidget {
  final T value;
  final List<T> items;
  final String Function(T) getLabel;
  final ValueChanged<T?> onChanged;
  final String? hint, title;
  // final IconData? icon;

  const MyDropdownButton(
      {super.key,
      required this.value,
      required this.items,
      required this.getLabel,
      required this.onChanged,
      this.title,
      // this.icon,
      this.hint});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        title != null
            ? Text("$title :",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500))
            : const SizedBox.shrink(),
        title != null ? SizedBox(height: 8.h) : const SizedBox.shrink(),
        DropdownButtonFormField<T>(
          menuMaxHeight: appHeight(context) * 0.7,
          itemHeight: 50.h,
          value: value,
          hint: hint != null
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(hint!,
                      style: TextStyle(
                          color: AppColor.primaryColor.withOpacity(0.3),
                          fontSize: 14.sp)),
                )
              : null,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13.sp,
            color: AppColor.primaryColor,
          ),
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide.none,
            ),
          ),
          items: items.map((v) {
            return DropdownMenuItem<T>(
              value: v,
              child: SizedBox(
                // width: appWidth(context) * 0.8,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child:
                      // Column(
                      //   children: [
                      Text(
                    getLabel(v),
                    style: TextStyle(
                        fontSize: 16.sp, color: AppColor.primaryColor),
                  ),
                  // Divider(
                  //   color: AppColor.primaryColor.withOpacity(0.1),
                  // )
                  //   ],
                  // ),
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          borderRadius: BorderRadius.circular(10.r),
          dropdownColor: AppColor.backgroundColor,
          iconEnabledColor: AppColor.color2,
          iconDisabledColor: AppColor.color2,
        ),
      ],
    );
  }
}
