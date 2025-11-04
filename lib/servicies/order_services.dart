import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:risha/core/error/failure.dart';
import 'package:risha/model/order/order_model.dart';

import '../api/dio_client.dart';
import '../api/end_points.dart';
import '../api/status_code.dart';
import '../core/error/server_exception.dart';
import '../core/utility/app_string.dart';
import '../core/utility/check_network.dart';
import '../model/order/country_model.dart';

class OrderServices {
  OrderServices(this.dioClient);
  DioClient dioClient;
  Map<String, dynamic> filters = {};

  // final CartServices _cartServices;

  // جلب جميع المنتجات
  Future<Either<Failure, List>> getMyOrders(
      {int? page,
      String? status,
      int? maxPrice,
      int? minPrice,
      int? country}) async {
    List l = [];
    if (await testInternet()) {
      try {
        Map<String, dynamic>? dataRequest = {'page': page};
        if (status != null) {
          dataRequest['status'] = status;
        }
        if (maxPrice != null) {
          dataRequest['max_price'] = maxPrice;
        }
        if (minPrice != null) {
          dataRequest['min_price'] = minPrice;
        }
        if (country != null) {
          dataRequest['country'] = country;
        }
        Response response = await dioClient.get(EndPoints.orderApiUrl,
            queryParameters: dataRequest, auth: true
            // queryParameters: filters,

            );

        if (response.statusCode == StatusCode.ok) {
          Map data = response.data;
          List orders = data["results"];
          if (orders.isNotEmpty) {
            int pagesCount = data["total_pages"];
            int productsCount = data["count"];
            int? nextPage = data["next_page"];
            // int? previousPage = data["previous_page"];
            l.add(orders.map((json) => OrderModel.fromJson(json)).toList());
            l.add(pagesCount);
            l.add(productsCount);
            l.add(nextPage);
            // l.add(previousPage);
            return right(l);
          } else {
            return right([]);
          }
        } else {
          return left(Failure(message: AppString.internalServerError));
          // throw Exception("Failed to load products");
        }
      } on ServerException catch (e) {
        return left(Failure(message: e.message));
      }
    } else {
      return left(Failure(message: AppString.internetConnectionError));
    }
  }

  Future<Either<Failure, bool>> cancelOrder(int orderID) async {
    if (await testInternet()) {
      try {
        Response response = await dioClient
            .delete(EndPoints.deleteOrderUrl(orderID), auth: true);

        if (response.statusCode == StatusCode.ok) {
          return right(true);
        } else if (response.statusCode == StatusCode.notFound) {
          Map data = response.data;
          String message = data["message"];
          return left(Failure(message: message));
        } else if (response.statusCode == StatusCode.unauthorized) {
          return left(Failure(message: AppString.unAutheriztionStatusError));
        } else {
          return left(Failure(message: AppString.internalServerError));
          // throw Exception("Failed to load products");
        }
      } on ServerException catch (e) {
        return left(Failure(message: e.message));
      }
    } else {
      return left(Failure(message: AppString.internetConnectionError));
    }
  }

  Future<Either<Failure, List<CountryModel>>> getAllCountries() async {
    if (await testInternet()) {
      try {
        Response response =
            await dioClient.get(EndPoints.countriesUrl, auth: true);

        if (response.statusCode == StatusCode.ok) {
          final data = response.data;
          final List dataMap = data["results"] as List;
          List<CountryModel> countries =
              dataMap.map((e) => CountryModel.fromJson(e)).toList();
          return right(countries);
        } else if (response.statusCode == StatusCode.notFound) {
          Map data = response.data;
          String message = data["message"];
          return left(Failure(message: message));
        } else if (response.statusCode == StatusCode.unauthorized) {
          return left(Failure(message: AppString.unAutheriztionStatusError));
        } else {
          return left(Failure(message: AppString.internalServerError));
          // throw Exception("Failed to load products");
        }
      } on ServerException catch (e) {
        return left(Failure(message: e.message));
      }
    } else {
      return left(Failure(message: AppString.internetConnectionError));
    }
  }

  Future<Either<Failure, bool>> createOrder(Map<String, dynamic> data) async {
    if (!await testInternet()) {
      return left(Failure(message: AppString.internetConnectionError));
    }

    try {
      FormData formData = FormData();

      // نبني JSON للطلب
      Map<String, dynamic> orderJson = {
        "country_id": data["country_id"],
        "customerName": data["customerName"],
        "latLocation": data["latLocation"],
        "longLocation": data["longLocation"],
        "phone": data["phone"],
        "payment_mode": data["payment_mode"],
        "items": []
      };

      // معالجة العناصر
      for (int i = 0; i < (data["items"] as List).length; i++) {
        var item = data["items"][i];

        // نبني JSON للعنصر
        Map<String, dynamic> itemJson = {
          "product_id": item["product_id"],
          "price": item["price"],
          "quantity": item["quantity"],
          "design_image": [],
          "logos": []
        };

        // رفع الصور وربط الأسماء
        for (int j = 0; j < (item["design_image"] as List).length; j++) {
          String fileName = "design_${i}_$j.png";
          itemJson["design_image"].add(fileName);

          formData.files.add(MapEntry(
            fileName,
            await MultipartFile.fromFile(
              item["design_image"][j],
              filename: fileName,
            ),
          ));
        }

        // معالجة الشعارات
        for (int j = 0; j < (item["logos"] as List).length; j++) {
          var logo = item["logos"][j];
          String fileName = "logo_${i}_$j.png";

          // JSON للشعار
          Map<String, dynamic> logoJson = {
            "image": fileName,
            "options": logo["options"]
          };
          itemJson["logos"].add(logoJson);

          // ملف صورة الشعار
          formData.files.add(MapEntry(
            fileName,
            await MultipartFile.fromFile(
              logo["image"],
              filename: fileName,
            ),
          ));
        }

        orderJson["items"].add(itemJson);
      }

      // إضافة JSON كامل في حقل واحد
      formData.fields.add(MapEntry("data", jsonEncode(orderJson)));

      // إرسال الطلب
      Response response = await dioClient.post(EndPoints.createOrderUrl,
          body: formData,
          auth: true,
          headers: {'Content-Type': 'multipart/form-data'},
          onsendProgress: (int sent, int total) {
        double progress = (sent / total) * 100;
        if (kDebugMode) {
          print("Progress: ${progress.toStringAsFixed(2)} %");
        }
      });

      if (response.statusCode == StatusCode.created) {
        return right(true);
      } else if (response.statusCode == StatusCode.notFound) {
        Map resData = response.data;
        return left(Failure(message: resData["message"] ?? "خطأ غير معروف"));
      } else if (response.statusCode == StatusCode.unauthorized) {
        return left(Failure(message: AppString.unAutheriztionStatusError));
      } else {
        return left(Failure(message: AppString.internalServerError));
      }
    } on DioException catch (e) {
      return left(Failure(message: e.message ?? "حدث خطأ أثناء الإرسال"));
    }
  }
}
