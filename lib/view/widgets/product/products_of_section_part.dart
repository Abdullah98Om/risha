import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:risha/model/section_model.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';
import '../../../controller/product/cubit/products_section_cubit.dart';
import '../../../core/widgets/loader.dart';
import 'product_widget.dart';

class ProductsOfSectionPart extends StatefulWidget {
  final SectionModel? selectedSection;
  const ProductsOfSectionPart({super.key, this.selectedSection});

  @override
  State<ProductsOfSectionPart> createState() => _ProductsOfSectionPartState();
}

class _ProductsOfSectionPartState extends State<ProductsOfSectionPart> {
  final ScrollController _scrollController = ScrollController();

  late ProductsSectionCubit productsSectionCubit;

  @override
  void initState() {
    super.initState();
    productsSectionCubit = context.read<ProductsSectionCubit>();

    // تحميل أول دفعة من المنتجات
    productsSectionCubit.fetchProduct(
      isRefresh: true,
      selectedSection: widget.selectedSection,
    );

    // listener للتحميل التلقائي عند التمرير
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 100 &&
          !productsSectionCubit.isLoading &&
          productsSectionCubit.hasMore) {
        productsSectionCubit.fetchProduct(
          selectedSection: widget.selectedSection,
        );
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
    return BlocBuilder<ProductsSectionCubit, ProductsSectionState>(
      builder: (context, state) {
        if (state is ProductsSectionInitialState) {
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is ProductsSectionLoadedState) {
          return GridView.builder(
            controller: _scrollController,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.w,
              mainAxisSpacing: 16.h,
              mainAxisExtent: MediaQuery.sizeOf(context).height * 0.31,
            ),
            itemCount:
                state.products.length + (productsSectionCubit.hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == state.products.length) {
                return Padding(padding: EdgeInsets.all(16.w), child: loader());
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
        } else if (state is ProductsSectionEmptyState) {
          return const Center(child: EmptyText(txt: "لا يوجد منتجات"));
        } else {
          return const Center(
              child: EmptyText(txt: "هنالك مشكلة في الحصول على المنتجات"));
        }
      },
    );
  }
}
