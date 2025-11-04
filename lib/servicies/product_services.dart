import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:risha/api/end_points.dart';
import 'package:risha/api/status_code.dart';
import 'package:risha/model/section_model.dart';
import 'package:risha/core/utility/check_network.dart';

import '../api/dio_client.dart';
import '../core/error/failure.dart';
import '../core/utility/app_string.dart';
import '../model/local/cart/cart_item_model.dart';
import '../model/product/product_model.dart';

class ProductService {
  ProductService(this.dioClient);
  DioClient dioClient;
  // final Dio _dio = DioClient().dio;
  Map<String, dynamic> filters = {
    // "category": "T-shirts",
    // "color": "blue",
    // "size": "XL",
  };

  // جلب جميع المنتجات
  Future<List<dynamic>> getProducts(
      int? page, SectionModel? selectedSection, String? name) async {
    List l = [];
    if (await testInternet()) {
      try {
        Map<String, dynamic>? dataRequest = {'page': page};
        if (selectedSection != null) {
          dataRequest['section'] = selectedSection.id;
        }
        if (name != null) {
          dataRequest['name'] = name;
        }
        Response response = await dioClient.get(EndPoints.productApiUrl,
            queryParameters: dataRequest, auth: false
            // queryParameters: filters,

            );

        if (response.statusCode == StatusCode.ok) {
          Map data = response.data;
          List products = data["products"];
          if (products.isNotEmpty) {
            int pagesCount = data["total_pages"];
            int productsCount = data["count"];
            int? nextPage = data["next_page"];
            // int? previousPage = data["previous_page"];
            l.add(products.map((json) => ProductModel.fromJson(json)).toList());
            l.add(pagesCount);
            l.add(productsCount);
            l.add(nextPage);
            // l.add(previousPage);
            return l;
          } else {
            return [];
          }
        } else {
          return l;
          // throw Exception("Failed to load products");
        }
      } catch (e) {
        return l;
        // throw Exception("Error: $e");
      }
    } else {
      return l;
    }
  }

  Future<Either<Failure, List<CartItemModel>>> getProductsByIds(
      List<CartItemModel> items) async {
    List<CartItemModel> newItems = [];
    if (await testInternet()) {
      try {
        Map<String, dynamic>? dataRequest = {
          "ids": [for (CartItemModel i in items) int.parse(i.productId)]
        };

        Response response = await dioClient.post(EndPoints.productsByIds,
            headers: {'Content-Type': 'application/json'},
            body: dataRequest,
            auth: false
            // queryParameters: filters,

            );

        if (response.statusCode == StatusCode.ok) {
          Map data = response.data;
          List products = data["products"];
          if (products.isNotEmpty) {
            for (var element in items) {
              final p = products.firstWhere(
                (toElement) {
                  return toElement["id"] == int.parse(element.productId);
                },
                // orElse: () => null, // لتجنب الخطأ إن لم يُوجد تطابق
              );

              if (p != null) {
                var pp = ProductModel.fromJson(p);
                final newPro = element.copyWith(product: pp);

                newItems.add(newPro);
              }
            }
            return right(newItems);
          } else {
            return left(Failure(message: "لا توجد منتجات"));
          }
        } else {
          return left(Failure(message: AppString.badRequestStatusError));
          // throw Exception("Failed to load products");
        }
      } catch (e) {
        return left(Failure(message: AppString.badRequestStatusError));
        // throw Exception("Error: $e");
      }
    } else {
      return left(Failure(message: AppString.internetConnectionError));
    }
  }

  // جلب جميع المنتجات المميزة
  Future<List<ProductModel>> getProductsStar() async {
    List<ProductModel> l = [];
    if (await testInternet()) {
      try {
        Response response =
            await dioClient.get(EndPoints.productsStar, auth: false);

        if (response.statusCode == StatusCode.ok) {
          Map data = response.data;
          List products = data["products_star"];
          if (products.isNotEmpty) {
            l.addAll(
                products.map((json) => ProductModel.fromJson(json)).toList());

            return l;
          } else {
            return [];
          }
        } else {
          return l;
          // throw Exception("Failed to load products");
        }
      } catch (e) {
        return l;
        // throw Exception("Error: $e");
      }
    } else {
      return l;
    }
  }

  // جلب منتج واحد عبر ID
  Future<ProductModel> getProductById(int id) async {
    try {
      Response response = await dioClient.get("${EndPoints.productApiUrl}$id/");
      if (response.statusCode == StatusCode.ok) {
        return ProductModel.fromJson(response.data);
      } else {
        throw Exception("Product not found");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  Future<List<SectionModel>> getSections() async {
    List<SectionModel> l = [];
    if (await testInternet()) {
      try {
        Response response = await dioClient.get(EndPoints.sectionApiUrl

            // queryParameters: filters,
            //  options: Options(extra: {"requiresAuth": true}),
            );

        if (response.statusCode == StatusCode.ok) {
          Map data = response.data;
          List sections = data["sections"];

          l.addAll(sections.map((json) => SectionModel.fromJson(json)));

          return l;
        } else {
          throw Exception("Failed to load products");
        }
      } catch (e) {
        throw Exception("Error: $e");
      }
    } else {
      return l;
    }
  }
}
