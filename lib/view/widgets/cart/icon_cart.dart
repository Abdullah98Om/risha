import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/routers/routers_name.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, RoutesName.cart);
        // Get.toNamed("/${MyPages.cart}");
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Icon(
          Icons.shopping_cart_outlined,
          color: Colors.white,
          size: 28.sp,
        ),
      ),
    );
  }
}
