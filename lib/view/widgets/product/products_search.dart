import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';
import '../../../controller/product/product/product_search/product_search_cubit.dart';
import 'product_widget.dart';

class ProductsSearch extends StatelessWidget {
  const ProductsSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return BlocBuilder<ProductSearchCubit, ProductSearchState>(
        builder: (context, state) {
          if (state is ProductSearchInitialState) {
            return Padding(
              padding: EdgeInsets.all(16.w),
              child:
                  const Center(child: EmptyText(txt: "ادخل اسم المنتج للبحث")),
            );
          } else if (state is ProductSearchDoneState) {
            return NotificationListener(
              onNotification: (notification) {
                if (notification is ScrollUpdateNotification) {
                  if (notification.metrics.pixels >=
                      notification.metrics.maxScrollExtent - 200) {
                    final cubit = context.read<ProductSearchCubit>();
                    if (!cubit.isLoading && cubit.hasMore) {
                      cubit.fetchProduct();
                    }
                  }
                }
                return false;
              },
              child: GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8.w,
                  mainAxisSpacing: 16.h,
                  mainAxisExtent: MediaQuery.sizeOf(context).height * 0.31,
                ),
                itemCount:
                    state.products.length + 1, // زيادة عنصر التحميل إن وُجد
                itemBuilder: (context, index) {
                  if (index < state.products.length) {
                    return Container(
                      decoration:
                          const BoxDecoration(color: Colors.transparent),
                      child: FadeInUp(
                        duration: const Duration(milliseconds: 800),
                        from: (25 * index.toDouble()) + 25,
                        child: ProductWidget(product: state.products[index]),
                      ),
                    );
                  } else {
                    final cubit = context.read<ProductSearchCubit>();
                    return Visibility(
                      visible: cubit.hasMore,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: loader(),
                      ),
                    );
                  }
                },
              ),
            );
          } else if (state is ProductSearchErrorState) {
            return const Center(
                child: EmptyText(txt: "هنالك مشكلة في الحصول على المنتجات"));
          } else {
            return const Center(child: EmptyText(txt: "لا توجد منتجات"));
          }
        },
      );
    });
  }
}
