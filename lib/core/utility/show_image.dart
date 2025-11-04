import 'dart:io';

import 'package:flutter/material.dart';

import '../theme/app_color.dart';
import '../widgets/my_network_image.dart';
import 'media_query.dart';

void showImage(
    {required context,
    required String title,
    required String image,
    bool fromFile = false}) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: AppColor.backgroundColor,
        title: Center(
            child: Text(maxLines: 1, overflow: TextOverflow.ellipsis, title)),
        content: Container(
          width: appWidth(context),
          height: appHeight(context) * 0.5,
          decoration: const BoxDecoration(color: AppColor.backgroundColor),
          child: Center(
            child: !fromFile
                ? MyNetworkImage(url: image)
                : Image.file(
                    File(image),
                    fit: BoxFit.contain,
                  ),
          ),
        ),
      );
    },
  );
}
