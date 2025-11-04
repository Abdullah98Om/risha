import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import 'package:risha/model/product/product_model.dart';

import '../../../widgets/product/product_widget.dart';

class TopProductsPart extends StatelessWidget {
  final List<ProductModel> products;
  const TopProductsPart({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      // products
      SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.31,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: products.length > 20 ? 20 : products.length,
          itemBuilder: (context, index) {
            return FadeInUp(
                duration: const Duration(milliseconds: 800),
                from: (25 * index.toDouble()) + 25,
                child: ProductWidget(product: products[index]));
          },
        ),
      ),
    ]);
  }
}
