import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';

import '../../widgets/product/all_products_part.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(title: "المنتجات"),
      body: Padding(
        padding:
            EdgeInsets.only(left: 16.w, right: 8.w, top: 24.w, bottom: 16.h),
        child: const AllProducts(),
      ),
    );
  }
}
