import 'package:flutter/material.dart';

import '../../core/theme/app_color.dart';

class EmptyText extends StatelessWidget {
  final String txt;
  const EmptyText({super.key, required this.txt});

  @override
  Widget build(BuildContext context) {
    return Text(txt,
        style: const TextStyle(color: AppColor.primaryOpasityColor));
  }
}
