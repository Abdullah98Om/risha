import 'package:flutter/material.dart';

import '../../core/theme/app_color.dart';

class MyDivider extends StatelessWidget {
  final Color color;
  const MyDivider({super.key, this.color = AppColor.primaryColor});

  @override
  Widget build(BuildContext context) {
    return Divider(color: color.withOpacity(0.1));
  }
}
