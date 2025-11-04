import 'package:flutter/material.dart';

/// كلاس أساسي لجميع أدوات القص
abstract class BaseClipper extends CustomClipper<Path> {
  /// دالة تجريدية لإجبار الكلاسات المشتقة على تعريف مسار القص
  @override
  Path getClip(Size size);

  /// إعادة القص عند الحاجة (افتراضياً لا يعيد القص)
  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
