import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/model/local/cart/cart_item_model.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';

import '../../core/utility/enums.dart';
import '../../model/order/country_model.dart';
import '../../servicies/order_services.dart';

part 'shaipping_state.dart';

class ShaippingCubit extends Cubit<ShaippingState> {
  final OrderServices _orderServices;
  ShaippingCubit(this._orderServices)
      : super(const ShaippingState(
          country: null,
          finalOrder: false,
          items: [],
          countries: [],
          price: 0,
        )) {
    loadCountries();
  }

  loadCountries() async {
    final res = await _orderServices.getAllCountries();

    res.fold((onLeft) {}, (onRight) {
      emit(state.copyWith(countries: onRight));
    });
  }

  String? lateLocation, longLocation;
  loadItemsCard(List<CartItemModel> items, int price) {
    emit(state.copyWith(items: items, price: price));
  }

  setLocation(LatLng location) {
    final newState = state.copyWith(
        latLocation: location.latitude, longLocation: location.longitude);
    emit(newState);
  }

  setFinalOrder(
      bool done, String name, String phone, String note, CountryModel country) {
    emit(state.copyWith(
        finalOrder: done,
        country: country,
        name: name,
        phone: phone,
        note: note));
  }

// فحص حجم الصورة لا يزيد عن 5 MB قبل رفعها
  checkSizeImage(imagePath, context) async {
    File file = File(imagePath);
    int sizeInBytes = await file.length();
    double sizeInMb = sizeInBytes / (1024 * 1024);

    if (sizeInMb > 5) {
      mySnackBar(
          context: context,
          icon: Icons.no_photography_sharp,
          title: "حجم الصورة",
          body: "حجم الصورة أكبر من 5MB.");
      if (kDebugMode) {
        print("حجم الصورة أكبر من 5MB");
      }
      return;
    }
  }

  sendOrder(BuildContext context) async {
    emit(state.copyWith(createLoader: true));
    final res = await _orderServices.createOrder({
      "country_id": state.country!.id,
      "customerName": state.name,
      "latLocation": state.latLocation.toString(),
      "longLocation": state.longLocation.toString(),
      "phone": state.phone,
      "payment_mode": PaymentMode.cod.name,
      "items": [
        for (var i in state.items)
          {
            "product_id": i.product!.id,
            "price": i.price,
            "quantity": i.count,
            "design_image": [for (var e in i.designImages) e],
            "logos": [
              for (var l in i.iconImages)
                {
                  "image": l.file.path,
                  "options": [
                    l.size != null ? l.size!.id : "",
                    l.type != null ? l.type!.id : "",
                  ]
                }
            ]
          }
      ]
    });
    emit(state.copyWith(createLoader: false));

    res.fold((error) {
      mySnackBar(context: context, title: "خطأ", body: error.message);
    }, (done) {
      Navigator.pushNamedAndRemoveUntil(
          context, RoutesName.indexPage, (route) => false);
      context.read<CartCubit>().clearCart();
      mySnackBar(
          context: context, title: "تم بنجاح", body: "تم أنشاء الطلب بنجاح");
    });
  }
}
