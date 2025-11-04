import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:risha/controller/product/product/product_cubit.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';
import 'product_widget.dart';

class AllProducts extends StatefulWidget {
  const AllProducts({super.key});

  @override
  State<AllProducts> createState() => _AllProductsState();
}

class _AllProductsState extends State<AllProducts> {
  late final ProductCubit productCubit;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    productCubit = context.read<ProductCubit>();

    // تحميل المنتجات عند فتح الصفحة
    final state = productCubit.state;

    if (state is! ProductLoadedState || state.products.isEmpty) {
      productCubit.fetchProduct(isRefresh: true);
    }

    // productCubit.fetchProduct(isRefresh: true);

    // التمرير إلى النهاية لتحميل المزيد
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 100 &&
          !productCubit.isLoading &&
          productCubit.hasMore) {
        productCubit.fetchProduct();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductInitialState) {
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is ProductLoadedState) {
          return GridView.builder(
            controller: _scrollController,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.w,
              mainAxisSpacing: 16.h,
              mainAxisExtent: MediaQuery.sizeOf(context).height * 0.31,
            ),
            itemCount: state.products.length +
                (productCubit.hasMore ? 1 : 0), // زيادة عنصر التحميل إن وُجد
            itemBuilder: (context, index) {
              if (index == state.products.length && productCubit.hasMore) {
                return Padding(
                  padding: EdgeInsets.all(16.w),
                  child: loader(),
                );
              }

              return Container(
                decoration: const BoxDecoration(color: Colors.transparent),
                child: FadeInUp(
                  duration: const Duration(milliseconds: 800),
                  from: (25 * index.toDouble()) + 25,
                  child: ProductWidget(product: state.products[index]),
                ),
              );
            },
          );
        } else if (state is ProductErrorState) {
          return const Center(
              child: EmptyText(txt: "هنالك مشكلة في الحصول على المنتجات"));
        } else {
          return const Center(child: EmptyText(txt: "لا توجد منتجات"));
        }
      },
    );
  }
}
