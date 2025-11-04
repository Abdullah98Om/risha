import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:risha/api/status_code.dart';
import 'package:risha/core/di/dependancy_injection.dart';
import 'package:risha/core/utility/storage/storage_key.dart';
import 'package:risha/core/utility/storage/storage_services.dart';
import 'api_consumer.dart';
import 'end_points.dart';

// class DioClient extends ApiConsumer {
//   late Dio _dio;
//   late StorageServices _storageServices;
//   late final Dio dio;

//   DioClient() {
//     _storageServices = getIt<StorageServices>();
//     _dio = Dio(BaseOptions(
//       baseUrl: EndPoints.baseUrl,
//       connectTimeout: const Duration(minutes: 5),
//       receiveTimeout: const Duration(minutes: 5),
//       sendTimeout: const Duration(minutes: 5),
//       validateStatus: (status) {
//         return status != null && status >= 200 && status < 500;
//       },
//     ));

//     _dio.interceptors.add(InterceptorsWrapper(
//       onRequest: (options, handler) async {
//         // bool requiresAuth = options.extra["requiresAuth"] ?? false;
//         // if (requiresAuth) {
//         String? token = _getAccessToken();
//         if (token != null) {
//           options.headers["Authorization"] = "Bearer $token";
//         }
//         // }
//         return handler.next(options);
//       },
//       onError: (DioException e, handler) async {
//         final isRefreshing =
//             e.requestOptions.path == EndPoints.accountRefreshToken;

//         if (e.response?.statusCode == StatusCode.unauthorized &&
//             !isRefreshing) {
//           bool refreshed = await _refreshToken();
//           if (refreshed) {
//             try {
//               return handler.resolve(await _retryRequest(e.requestOptions));
//             } catch (ex) {
//               print("🔴 فشل إعادة إرسال الطلب: $e");
//               return handler.next(e);
//             }
//           } else {
//             logoutUser();
//           }
//         }
//         return handler.next(e);
//       },
//     ));
//   }

//   // ✅ استرجاع `access_token` من التخزين
//   String? _getAccessToken() {
//     return _storageServices.getValue(AppStorageKey.accessToken);
//   }

//   // ✅ تحديث `access_token` باستخدام `refresh_token`
//   Future<bool> _refreshToken() async {
//     String? refreshToken =
//         _storageServices.getValue(AppStorageKey.refreshToken);

//     if (refreshToken == null) return false;

//     try {
//       final response = await _dio.post(EndPoints.accountRefreshToken,
//           options: Options(extra: {"requiresAuth": false}), // هذا يمنع التكرار
//           data: {"refresh": refreshToken});

//       if (response.statusCode == StatusCode.ok &&
//           response.data['access'] != null) {
//         String newAccessToken = response.data['access'];
//         _storageServices.setValue(AppStorageKey.accessToken, newAccessToken);
//         return true;
//       }
//     } catch (e) {
//       print("🔴 فشل تحديث التوكن: $e");
//       return false;
//     }
//     return false;
//   }

//   // ✅ إعادة تنفيذ الطلب بعد تحديث التوكن
//   Future<dynamic> _retryRequest(RequestOptions requestOptions) async {
//     String? newToken = _getAccessToken();
//     requestOptions.headers["Authorization"] = "Bearer $newToken";
//     return _dio.fetch(requestOptions);
//   }

//   // ✅ تسجيل خروج المستخدم عند انتهاء صلاحية `refresh_token`
//   void logoutUser() {
//     _storageServices.clearAll();
//     _storageServices.setValue(AppStorageKey.isSkippedOnBoarding, true);

//     // Navigator.pushNamedAndRemoveUntil(context, newRouteName, predicate)

//     // Get.toNamed("/${MyPages.login}");

//     print("🔴 تم تسجيل خروج المستخدم بسبب انتهاء صلاحية التوكن");
//   }

//   @override
//   Future<Response> get(String path,
//       {Map<String, dynamic>? queryParameters,
//       Map<String, String>? headers,
//       bool auth = false}) async {
//     try {
//       final response = await _dio.get(
//         path,
//         queryParameters: queryParameters,
//         options: Options(headers: headers, extra: {"requiresAuth": auth}),
//       );
//       return response;
//     } on DioException catch (e) {
//       // التعامل مع الاستثناءات هنا
//       throw Exception("فشل في إرسال الطلب: $e");
//     }
//   }

//   @override
//   Future<Response> post(String path,
//       {dynamic body,
//       Map<String, String>? headers,
//       bool auth = false,
//       Map<String, dynamic>? queryParameters,
//       Function(int, int)? onsendProgress}) async {
//     try {
//       final response = await _dio.post(
//         path,
//         data: body,
//         options: Options(headers: headers, extra: {"requiresAuth": auth}),
//         queryParameters: queryParameters,
//         onSendProgress: onsendProgress,
//       );

//       return response;
//     } on DioException catch (e) {
//       // التعامل مع الاستثناءات هنا
//       throw Exception("فشل في إرسال الطلب: $e");
//     }
//   }

//   @override
//   Future<Response> delete(String path,
//       {Map<String, dynamic>? body,
//       Map<String, String>? headers,
//       bool auth = false,
//       Map<String, dynamic>? queryParameters}) async {
//     try {
//       final response = await _dio.delete(path,
//           data: body,
//           options: Options(
//             headers: headers,
//             extra: {"requiresAuth": auth},
//           ),
//           queryParameters: queryParameters);
//       return response;
//     } on DioException catch (e) {
//       // التعامل مع الاستثناءات هنا
//       throw Exception("فشل في إرسال الطلب: $e");
//     }
//   }

//   @override
//   Future<Response> put(String path,
//       {Map<String, dynamic>? body,
//       Map<String, String>? headers,
//       bool responseIsParsing = true,
//       bool auth = false,
//       Map<String, dynamic>? queryParameters}) async {
//     try {
//       final response = await _dio.put(
//         path,
//         data: body,
//         queryParameters: queryParameters,
//         options: Options(
//           headers: headers,
//           extra: {"requiresAuth": auth},
//         ),
//       );

//       return response;
//     } on DioException catch (e) {
//       // التعامل مع الاستثناءات هنا
//       throw Exception("فشل في إرسال الطلب: $e");
//     }
//   }

//   Future<Response> uploadFile(
//     String path,
//     formData, {
//     bool auth = false,
//   }) async {
//     try {
//       return await _dio.post(
//         path,
//         data: formData,
//         options: Options(
//           // headers: {"Content-Type": "multipart/form-data"},
//           extra: {"requiresAuth": auth},
//         ),
//       );
//     } on DioException catch (e) {
//       // التعامل مع الاستثناءات هنا
//       throw Exception("فشل في إرسال الطلب: $e");
//     }
//   }
// }

// // 🔹 طلب عام بدون مصادقة (requiresAuth = false)

// // Response response = await DioClient().dio.get("products/");
// // 🔹 سيتم إرسال الطلب بدون Authorization في headers.

// // 🔹 طلب يحتاج إلى مصادقة (requiresAuth = true)

// // Response response = await DioClient().dio.get(
// //   "user/profile/",
// //   options: Options(extra: {"requiresAuth": true}),
// // );
class DioClient extends ApiConsumer {
  late Dio _dio;
  late StorageServices _storageServices;
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  DioClient._internal() {
    _storageServices = getIt<StorageServices>();
    _dio = Dio(BaseOptions(
      baseUrl: EndPoints.baseUrl,
      connectTimeout: const Duration(minutes: 5),
      receiveTimeout: const Duration(minutes: 5),
      sendTimeout: const Duration(minutes: 5),
      validateStatus: (status) =>
          status != null && status >= 200 && status <= 500,
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        bool requiresAuth = options.extra["requiresAuth"] ?? false;
        if (requiresAuth) {
          final token = _getAccessToken();
          if (token != null) {
            options.headers["Authorization"] = "Bearer $token";
          }
        }
        handler.next(options);
      },
      onError: (e, handler) async {
        if (e.response?.statusCode == StatusCode.unauthorized &&
            e.requestOptions.path != EndPoints.accountRefreshToken) {
          if (await _refreshToken()) {
            final newRequest = await _retryRequest(e.requestOptions);
            return handler.resolve(newRequest);
          } else {
            logoutUser();
          }
        }
        handler.next(e);
      },
    ));
  }
  // دالة للتعامل مع الأخطاء بطريقة آمنة
  // String handleDioError(DioException e) {
  //   if (e.type == DioExceptionType.connectionTimeout) {
  //     return 'انتهت مهلة الاتصال بالخادم، حاول مرة أخرى.';
  //   } else if (e.type == DioExceptionType.receiveTimeout) {
  //     return 'الخادم لم يستجب في الوقت المحدد.';
  //   } else if (e.type == DioExceptionType.badResponse) {
  //     final statusCode = e.response?.statusCode;
  //     switch (statusCode) {
  //       case 400:
  //         return 'طلب غير صالح (Bad Request).';
  //       case 401:
  //         return 'غير مصرح لك بالوصول (Unauthorized).';
  //       case 403:
  //         return 'تم رفض الوصول.';
  //       case 404:
  //         return 'العنصر المطلوب غير موجود.';
  //       case 500:
  //         return 'حدث خطأ في الخادم، يرجى المحاولة لاحقًا.';
  //       default:
  //         return 'خطأ غير معروف: $statusCode';
  //     }
  //   } else if (e.type == DioExceptionType.cancel) {
  //     return 'تم إلغاء الطلب.';
  //   } else {
  //     return 'تعذر الاتصال بالخادم.';
  //   }
  // }

  String? _getAccessToken() =>
      _storageServices.getValue(AppStorageKey.accessToken);

  Future<bool> _refreshToken() async {
    final refreshToken = _storageServices.getValue(AppStorageKey.refreshToken);
    if (refreshToken == null) return false;

    try {
      final response = await _dio.post(
        EndPoints.accountRefreshToken,
        data: {"refresh": refreshToken},
        options: Options(extra: {"requiresAuth": false}),
      );

      if (response.statusCode == StatusCode.ok &&
          response.data['access'] != null) {
        _storageServices.setValue(
            AppStorageKey.accessToken, response.data['access']);
        return true;
      }
    } catch (_) {}
    return false;
  }

  Future<Response> _retryRequest(RequestOptions requestOptions) async {
    final newToken = _getAccessToken();
    requestOptions.headers["Authorization"] = "Bearer $newToken";
    return _dio.fetch(requestOptions);
  }

  void logoutUser() {
    _storageServices.removeValue(AppStorageKey.accessToken);
    _storageServices.removeValue(AppStorageKey.refreshToken);
    _storageServices.removeValue(AppStorageKey.userID);

    // _storageServices.clearAll();
    if (kDebugMode) {
      print("🔴 تم تسجيل خروج المستخدم بسبب انتهاء صلاحية التوكن");
    }
  }

  @override
  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters,
      Map<String, String>? headers,
      bool auth = false}) async {
    return _dio.get(path,
        queryParameters: queryParameters,
        options: Options(headers: headers, extra: {"requiresAuth": auth}));
  }

  @override
  Future<Response> post(String path,
      {dynamic body,
      Map<String, String>? headers,
      bool auth = false,
      Map<String, dynamic>? queryParameters,
      Function(int, int)? onsendProgress}) async {
    return _dio.post(path,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers, extra: {"requiresAuth": auth}),
        onSendProgress: onsendProgress);
  }

  @override
  Future<Response> delete(String path,
      {dynamic body,
      Map<String, String>? headers,
      bool auth = false,
      Map<String, dynamic>? queryParameters}) async {
    return _dio.delete(path,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers, extra: {"requiresAuth": auth}));
  }

  @override
  Future<Response> put(String path,
      {dynamic body,
      Map<String, String>? headers,
      bool auth = false,
      Map<String, dynamic>? queryParameters}) async {
    return _dio.put(path,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers, extra: {"requiresAuth": auth}));
  }

  Future<Response> uploadFile(String path, FormData formData,
      {bool auth = false}) async {
    return _dio.post(path,
        data: formData, options: Options(extra: {"requiresAuth": auth}));
  }
}
