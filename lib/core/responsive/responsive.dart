import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const Responsive({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

// This size work fine on my design, maybe you need some customization depends on your design

  // This isMobile, isTablet, isDesktop help us later
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width.w < 850;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width.w < 1100 &&
      MediaQuery.of(context).size.width.w >= 850;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width.w >= 1100;

  // static double widthScreen(BuildContext context) =>
  //     MediaQuery.of(context).size.width.w;
  // static double heightScreen(BuildContext context) =>
  //     MediaQuery.of(context).size.height.h;
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    // If our width is more than 1100 then we consider it a desktop
    if (size.width >= 1100) {
      return desktop;
    }
    // If width it less then 1100 and more then 850 we consider it as tablet
    else if (size.width >= 850 && tablet != null) {
      return tablet!;
    }
    // Or less then that we called it mobile
    else {
      return mobile;
    }
  }
}
