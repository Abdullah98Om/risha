import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_color.dart';
import '../cart/icon_cart.dart';

AppBar myMainAppBar(advancedDrawerController, {String title = ""}) {
  // IndexController indexController = Get.find<IndexController>();
  return AppBar(
    elevation: 0,
    leading: IconButton(
        onPressed: () {
          advancedDrawerController.value = AdvancedDrawerValue.visible();
          advancedDrawerController.showDrawer();
        },
        icon: ValueListenableBuilder<AdvancedDrawerValue>(
          valueListenable: //  indexController.
              advancedDrawerController,
          builder: (_, value, __) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Icon(
                value.visible ? Icons.clear : Icons.menu,
                key: ValueKey<bool>(value.visible),
                size: 25.sp,
              ),
            );
          },
        )),
    foregroundColor: Colors.white,
    backgroundColor: AppColor.primaryColor,
    actions: const [CartIcon()],
    title: Text(
      title,
      // indexController.selectedTitle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
  );
}

AppBar myAppBar({String title = "", Widget? icon}) {
  return AppBar(
    elevation: 0,
    actions: icon != null
        ? [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: icon,
            )
          ]
        : null,
    foregroundColor: Colors.white,
    backgroundColor: AppColor.primaryColor,
    title: Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
  );
}

class NoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NoAppBar({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return AppBar();
  }

  @override
  Size get preferredSize => const Size.fromHeight(0);
}
