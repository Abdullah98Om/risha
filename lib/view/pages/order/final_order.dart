import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/shaipping/shaipping_cubit.dart';
import 'package:risha/core/di/dependancy_injection.dart';
import 'package:risha/core/utility/enums.dart';
import 'package:risha/core/utility/storage/storage_key.dart';
import 'package:risha/core/utility/storage/storage_services.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/core/widgets/my_button.dart';

import '../../../core/theme/app_color.dart';
import '../../../model/order/order_model.dart';
import '../../widgets/order/items_order.dart';
import '../../widgets/order/long_order_card_widget.dart';

class FinalOrder extends StatelessWidget {
  const FinalOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColor.primaryColor,
            foregroundColor: Colors.white,
            centerTitle: true,
            title: Text(
              "تفاصيل الطلب",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            bottom: TabBar(
                labelColor: Colors.white,
                unselectedLabelColor: AppColor.greyColor,
                indicatorColor: Colors.white,
                dividerColor: AppColor.primaryColor.withOpacity(0.5),
                tabs: [
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                      child: Center(
                          child: Text(
                        "الطلب",
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ))),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                      child: Center(
                          child: Text(
                        "العناصر",
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ))),
                ]),
          ),
          body: TabBarView(
            children: [
              // shaipping info
              Padding(
                padding: EdgeInsets.all(16.w),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // order card
                      BlocBuilder<ShaippingCubit, ShaippingState>(
                        builder: (context, state) {
                          final ss = getIt<StorageServices>();
                          return LongOrderCardWidget(
                            order: OrderModel(
                                id: 0,
                                createAt: DateTime.now().toString(),
                                customerName: state.name,
                                country: state.country!,
                                finalPrice: state.price +
                                    (state.country != null
                                        ? state.country!.price
                                        : 0),
                                latLocation: state.latLocation!,
                                longLocation: state.longLocation!,
                                note: state.note,
                                orderItems: [],
                                paymentMode: PaymentMode.cod.name,
                                paymentStatus: PaymentStatus.Unpaid.name,
                                phone: state.phone,
                                price: state.price,
                                status: StatusOrder.processing.name,
                                updatedAt: DateTime.now().toString(),
                                user: ss.getValue(AppStorageKey.userID)),
                          );
                        },
                      ),
                      SizedBox(height: 24.h),
                      // send order
                      FadeInUp(
                        child: BlocBuilder<ShaippingCubit, ShaippingState>(
                          builder: (context, state) {
                            return state.createLoader
                                ? loader(color: AppColor.color2)
                                : MyButton(
                                    title: "أرسال الطلب",
                                    color: AppColor.color2,
                                    onTap: () {
                                      context
                                          .read<ShaippingCubit>()
                                          .sendOrder(context);
                                    },
                                  );
                          },
                        ),
                      ),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
              // items
              BlocBuilder<ShaippingCubit, ShaippingState>(
                builder: (context, state) {
                  return ItemsOrderCardForDetailes(
                      items: state.items, price: state.price);
                },
              ),
            ],
          )),
    );
  }
}
