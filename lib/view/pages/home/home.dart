import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/product/cubit/products_star/products_star_cubit.dart';
import 'package:risha/controller/product/product/product_cubit.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/widgets/loader.dart';

import '../../../core/ads/ad_banner.dart';
import '../../../core/di/dependancy_injection.dart';
import 'widgets/section_part.dart';
import 'widgets/title_sections.dart';
import 'widgets/top_products_part.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // sections
        const SectionPart(),
        SizedBox(height: 24.h),

        // BODY
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: BlocProvider(
            create: (context) => getIt<ProductsStarCubit>(),
            child: Column(
              children: [
                // top products title

                BlocBuilder<ProductsStarCubit, ProductsStarState>(
                  builder: (context, state) {
                    if (state is ProductsStarInitial) {
                      return loader();
                    } else if (state is ProductsStarLoadedState) {
                      return Column(
                        children: [
                          if (state.starProducts.isNotEmpty)
                            const TitleSection(
                              mainTitleSection: "المنتجات المميزة",
                              seconderyTitle: "",
                            ),
                          const SizedBox(height: 8),
                          // Top Products Part

                          if (state.starProducts.isNotEmpty)
                            FadeInUp(
                              duration: const Duration(milliseconds: 400),
                              child:
                                  TopProductsPart(products: state.starProducts),
                            ),
                        ],
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),

                SizedBox(height: 16.h),
                Padding(
                  padding: EdgeInsets.only(right: 16.w),
                  child: const AdBanner1(),
                ),
                //   products title
                TitleSection(
                  mainTitleSection: "المنتجات",
                  seconderyTitle: "عرض الكل",
                  onTap: () {
                    Navigator.pushNamed(context, RoutesName.productsPage);
                    // Get.toNamed("/${MyPages.productsPage}");
                  },
                ),
                const SizedBox(height: 8),
                //   Products Part
                BlocBuilder<ProductCubit, ProductState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        FadeInUp(
                            duration: const Duration(milliseconds: 400),
                            child: TopProductsPart(
                              products: state.products.length > 20
                                  ? state.products.sublist(0, 20)
                                  : state.products,
                            )),
                      ],
                    );
                  },
                ),

                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
        SizedBox(height: 80.h),
      ],
    );
  }
}
