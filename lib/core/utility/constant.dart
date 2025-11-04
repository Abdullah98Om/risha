import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/theme/app_color.dart';

/////////////////////////////////////////////////////////////
const LinearGradient linearGradient1 = LinearGradient(
    colors: [AppColor.primaryColor, AppColor.color2],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter);

final LinearGradient linearGradient2 = LinearGradient(
  begin: Alignment.bottomLeft,
  end: Alignment.topRight,
  colors: [AppColor.primaryColor, Colors.blueGrey.withOpacity(0.5)],
);

BoxShadow navbarShadow = BoxShadow(
    color: const Color(0xff5E5E5E).withOpacity(0.1),
    blurRadius: 5,
    offset: Offset(0, 4.h));

BoxShadow productShadow = BoxShadow(
    color: const Color(0xff000000).withOpacity(0.02),
    blurRadius: 8,
    offset: const Offset(0, -4));
//////////////////////////////////////////////////

///////////////////////////////////////////////////
///
const String enFont = "Roboto";
const String arFont = "Almarai";

///////////////////////////////////////////////////////


