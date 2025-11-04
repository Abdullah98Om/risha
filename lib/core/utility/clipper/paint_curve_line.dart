import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaintCurvePainter extends CustomPainter {
  List<Offset> points = []; // لتخزين النقاط المحسوبة من المسار

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.transparent
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;

    Path path = Path();
    Offset p0 = Offset(0, size.height * 0.5 - 30.h);
    Offset p1 = Offset(size.width / 2, size.height - 30.h);
    Offset p2 = Offset(size.width, size.height * 0.5 - 30.h);

    path.moveTo(p0.dx, p0.dy);
    path.quadraticBezierTo(p1.dx, p1.dy, p2.dx, p2.dy);
    canvas.drawPath(path, paint);

    // استخدام PathMetrics لاستخراج النقاط
    PathMetrics pathMetrics = path.computeMetrics();

    for (PathMetric metric in pathMetrics) {
      for (double i = 0; i <= 1; i += 0.2) {
        // تقسيم المنحنى إلى 4 نقاط
        Tangent? tangent = metric.getTangentForOffset(metric.length * i);
        if (tangent != null) {
          points.add(tangent.position); // إضافة النقطة
        }
      }
    }

    // رسم النقاط المحسوبة على المنحنى
    Paint pointPaint = Paint()..color = Colors.transparent;
    for (Offset point in points) {
      canvas.drawCircle(point, 5, pointPaint); // رسم دائرة صغيرة في كل نقطة
    }
    // print(points);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
