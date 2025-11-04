import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../api/dio_client.dart';
import '../api/end_points.dart';
import '../api/status_code.dart';
import '../core/error/failure.dart';
import '../core/error/server_exception.dart';
import '../core/utility/app_string.dart';
import '../core/utility/check_network.dart';
import '../model/community/community_model.dart';

class CommunityServices {
  CommunityServices(this.dioClient);
  DioClient dioClient;
  Map<String, dynamic> filters = {};

  // جلب جميع المنتجات
  Future<Either<Failure, List>> getCommunities(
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
        Response response = await dioClient.get(EndPoints.communityApiUrl,
            queryParameters: dataRequest, auth: true
            // queryParameters: filters,

            );

        if (response.statusCode == StatusCode.ok) {
          Map data = response.data;
          List communityApiUrl = data["results"];
          if (communityApiUrl.isNotEmpty) {
            int pagesCount = data["total_pages"];
            int productsCount = data["count"];
            int? nextPage = data["next_page"];
            // int? previousPage = data["previous_page"];
            l.add(communityApiUrl
                .map((json) => CommunityModel.fromJson(json))
                .toList());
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
}
