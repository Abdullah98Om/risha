import 'dart:ui';

import 'base_clipper.dart';

class MyCurveClipper extends BaseClipper {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height * 0.5);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height * 0.5);
    path.lineTo(size.width, 0);
    // path.close();
    return path;
  }
}

class MyCurveClipper2 extends BaseClipper {
  MyCurveClipper2();

  @override
  Path getClip(Size size) {
    Path path = Path();
    // تحديد الزوايا العلوية بدون قص
    path.lineTo(0, size.height * 0.95);

    // إنشاء منحنى من الأسفل
    // path.quadraticBezierTo(
    //   0, size.height * 0.95, // نقطة التحكم (منتصف العرض)
    //   size.width, size.height * 0.95, // النقطة النهائية
    // );

    // // إنشاء منحنى من الأسفل
    path.quadraticBezierTo(
      size.width / 2, size.height, // نقطة التحكم (منتصف العرض)
      size.width, size.height * 0.95, // النقطة النهائية
    );

    // إغلاق المسار
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }
}

class MyCurveClipperButton extends BaseClipper {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0, size.height * 0.7);

    // إنشاء منحنى من الأسفل
    path.quadraticBezierTo(
      size.width / 2, size.height, // نقطة التحكم (منتصف العرض)
      size.width, size.height * 0.7, // النقطة النهائية
    );

    path.lineTo(size.width, 0);

    path.quadraticBezierTo(
      size.width / 2, size.height * 0.15, // نقطة التحكم (منتصف العرض)
      0, 0, // النقطة النهائية
    );

    // إغلاق المسار
    // path.close();
    return path;
  }
}
