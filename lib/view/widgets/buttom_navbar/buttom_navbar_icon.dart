import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/index/index_cubit.dart';

import '../../../core/theme/app_color.dart';

class ButtomNavbarIcon extends StatelessWidget {
  final bool selected;
  final IconData icon;
  final double size;
  final int index;
  const ButtomNavbarIcon(
      {super.key,
      required this.index,
      required this.selected,
      required this.icon,
      this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 3.w),
      child: InkWell(
        onTap: () {
          context.read<IndexCubit>().setSelectionPage(index);
          // controller.selectionPage = index;
        },
        child: ClipOval(
          child: Container(
              height: MediaQuery.sizeOf(context).height * 0.06,
              width: MediaQuery.sizeOf(context).height * 0.06,
              decoration: BoxDecoration(
                color: selected
                    ? AppColor.primaryOpasityColor
                    : Colors.transparent,
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: selected ? AppColor.primaryColor : AppColor.greyColor,
                  size: size,
                ),
              )),
        ),
      ),
    );
  }
}
