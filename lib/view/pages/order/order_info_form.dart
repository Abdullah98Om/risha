import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:risha/controller/auth/profile/profile_cubit.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/core/di/dependancy_injection.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/app_image_url.dart';
import 'package:risha/core/utility/media_query.dart';
import 'package:risha/core/widgets/my_dropdown_button.dart';

import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';

import '../../../controller/cart/cubit/cart_state.dart';
import '../../../controller/shaipping/shaipping_cubit.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/widgets/my_button.dart';
import '../../../core/widgets/my_network_image.dart';
import '../../../model/order/country_model.dart';
import '../../widgets/my_text_field.dart';
import 'final_order.dart';

class OrderInfoForm extends StatefulWidget {
  const OrderInfoForm({super.key});

  @override
  State<OrderInfoForm> createState() => _OrderInfoFormState();
}

class _OrderInfoFormState extends State<OrderInfoForm> {
  TextEditingController nameTextEditingController = TextEditingController();
  TextEditingController phoneTextEditingController = TextEditingController();
  TextEditingController noteTextEditingController = TextEditingController();

  bool errorName = true;
  bool errorPhone = true;

  CountryModel? country;

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final stateCartCubit = context.read<CartCubit>().state as CartLoadedState;
    final stateProfileCubit = context.read<ProfileCubit>().state;
    return BlocProvider(
      create: (context) => getIt<ShaippingCubit>()
        ..loadItemsCard(stateCartCubit.items, stateCartCubit.cartPrice),
      child: BlocBuilder<ShaippingCubit, ShaippingState>(
        builder: (context, state) {
          return !state.finalOrder
              ? Scaffold(
                  appBar: myAppBar(title: "معلومات الزبون"),
                  body: Padding(
                    padding:
                        EdgeInsets.only(top: 16.w, right: 16.w, left: 16.w),
                    child: ListView(
                      children: [
                        // user image or App icon (when no login)
                        Container(
                          padding: EdgeInsets.all(20.w),
                          width: 110.0.w,
                          height: 110.0.w,
                          margin: EdgeInsets.only(
                            top: 16.0.h,
                            bottom: 16.h,
                          ),
                          clipBehavior: Clip.antiAlias,
                          decoration: const BoxDecoration(
                            color: AppColor.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: stateProfileCubit is ProfileSuccessState
                              ? MyNetworkImage(
                                  fit: BoxFit.contain,
                                  url: stateProfileCubit.user.image)
                              : Image.asset(AppImageUrl.logoWhite),
                        ),
                        Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyTextFieldWithTitle(
                                  title: "أسم الزبون",
                                  onSubmitted: (p1) {},
                                  textEditingController:
                                      nameTextEditingController,
                                  keyboardType: TextInputType.text,
                                  validator: (p0) {
                                    setState(() {
                                      errorName = p0.isEmpty ? false : true;
                                    });
                                  },
                                  errorMessage:
                                      errorName ? "" : "لا يمكن ترك الأسم فارغ",
                                  errorValid: errorName,
                                  hintText: "ادخل أسم الزبون الكامل ..",
                                  onChanged: (p0) {
                                    // context.read<ShaippingCubit>().name = p0;
                                  },
                                  icon: Icons.person),
                              SizedBox(height: 16.h),
                              MyTextFieldWithTitle(
                                  title: "رقم الهاتف",
                                  onSubmitted: (p1) {},
                                  errorValid: errorPhone,
                                  keyboardType: TextInputType.phone,
                                  textEditingController:
                                      phoneTextEditingController,
                                  errorMessage: errorPhone
                                      ? ""
                                      : "أدخل رقم الهاتف (مثال 0770xxxxxxx)",
                                  validator: (p0) {
                                    setState(() {
                                      errorPhone =
                                          (p0.isEmpty && p0.length != 11)
                                              ? false
                                              : true;
                                    });
                                  },
                                  hintText:
                                      "ادخل رقم هاتفك (مثال :077xxxxxxxx)",
                                  onChanged: (p0) {
                                    // state.phone = p0;
                                  },
                                  icon: Icons.phone_android),
                              SizedBox(height: 16.h),
                              MyTextFieldWithTitle(
                                  title: "ملاحظات",
                                  textEditingController:
                                      noteTextEditingController,
                                  keyboardType: TextInputType.text,
                                  onSubmitted: (p1) {},
                                  errorValid: true,
                                  validator: (p0) {},
                                  hintText: "ادخل ملاحظات تخص الطلب ..",
                                  onChanged: (p0) {},
                                  icon: Icons.person),
                              SizedBox(height: 16.h),
                              if (state.countries.isNotEmpty)
                                MyDropdownButton(
                                    title: "المحافظة",
                                    // icon: Icons.location_city,
                                    hint: "حدد المحافظة",
                                    value: country,
                                    items: state.countries,
                                    getLabel: (label) => label!.name,
                                    onChanged: (c) {
                                      setState(() {
                                        country = c;
                                      });
                                    }),
                              SizedBox(height: 16.h),
                              Text("العنوان : ",
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500)),
                              SizedBox(height: 8.h),
                              Center(
                                child: SizedBox(
                                  width: MediaQuery.sizeOf(context).width * 0.6,
                                  child: MyButton(
                                    color: AppColor.primaryColor,
                                    title: "تحديد عنواني",
                                    icon: Icons.location_on_outlined,
                                    onTap: () {
                                      Navigator.pushNamed(
                                              context, RoutesName.myLocation)
                                          .then((loc) {
                                        LatLng? myLocation = loc as LatLng?;
                                        if (myLocation != null) {
                                          context
                                              .read<ShaippingCubit>()
                                              .setLocation(myLocation);
                                        }
                                      });
                                      // Get.toNamed("/${MyPages.myLocation}");
                                    },
                                    height: 50,
                                    outline: true,
                                  ),
                                ),
                              ),
                              if (state.latLocation != null &&
                                  state.longLocation != null)
                                SizedBox(height: 8.h),
                              if (state.latLocation != null &&
                                  state.longLocation != null)
                                SizedBox(
                                  width: appWidth(context),
                                  child: Center(
                                    child: Text(
                                        " ( ${state.latLocation},${state.longLocation})",
                                        maxLines: 1,
                                        style: TextStyle(
                                            color: AppColor.color2,
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w500)),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        SizedBox(height: 16.h),
                        Center(
                          child: SizedBox(
                            // width: MediaQuery.of(context).size.width * 0.6,
                            child: MyButton(
                              title: "متابعة أكمال الطلب",
                              textColor: Colors.white,
                              color: AppColor.color2,
                              onTap: () {
                                _formKey.currentState!.validate();
                                if (errorName && errorPhone) {
                                  if (country != null) {
                                    if (state.latLocation != null &&
                                        state.longLocation != null) {
                                      // List<CartItemModel> items = [];
                                      // int price = 0;
                                      // try {
                                      //   items = (context.read<CartCubit>().state
                                      //           as CartLoadedState)
                                      //       .items;
                                      //   price = (context.read<CartCubit>().state
                                      //           as CartLoadedState)
                                      //       .cartPrice;
                                      // } catch (_) {}
                                      // context
                                      //     .read<ShaippingCubit>()
                                      //     .loadItemsCard(items, price);
                                      context
                                          .read<ShaippingCubit>()
                                          .setFinalOrder(
                                              true,
                                              nameTextEditingController.text,
                                              phoneTextEditingController.text,
                                              noteTextEditingController.text,
                                              country!);
                                    } else {
                                      mySnackBar(
                                          context: context,
                                          backgroundColor: const Color.fromARGB(
                                              255, 235, 179, 9),
                                          title: "العنوان",
                                          body: "لا يمكن ترك العنوان فارغ");
                                    }
                                  } else {
                                    mySnackBar(
                                        context: context,
                                        backgroundColor: const Color.fromARGB(
                                            255, 235, 179, 9),
                                        title: "المحافظة",
                                        body:
                                            "لا يمكن ترك المحافظة بدون تحديد");
                                  }

                                  // state.finalOrder
                                }

                                // Navigator.pushNamed(
                                //     context, RoutesName.finalOrder);
                                // Get.toNamed("/${MyPages.finalOrder}");
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ),
                  ),
                )
              : const FinalOrder();
        },
      ),
    );
  }
}
