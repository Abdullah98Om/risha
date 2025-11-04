import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:risha/api/dio_client.dart';
import 'package:risha/core/error/failure.dart';
import 'package:risha/core/error/server_exception.dart';
import 'package:risha/core/utility/app_string.dart';
import 'package:risha/core/utility/check_network.dart';
import 'package:risha/core/utility/storage/storage_key.dart';
import 'package:risha/core/utility/storage/storage_services.dart';
import 'package:risha/model/local/session/session_model.dart';
import 'package:risha/model/user/user_model.dart';
import 'package:risha/api/end_points.dart';
import 'package:risha/api/status_code.dart';

abstract class IAuthService {
  login({required String email, required String password});
  register(
      {required String email,
      required String password,
      required String phone,
      required String firstName,
      required String lastName});
  getUser();
  logout();

  get isLoggedIn;
  // get token;
  // get refreshToken;
  saveSession(
      {required String token, required String refresh, required int userID});
  updateProfile(UserModel user);
  uploadImageProfile(String pathImg);
}

class AuthService extends IAuthService {
  final DioClient _dioClient;
  final StorageServices _storageServices;

  AuthService(this._dioClient, this._storageServices);

  @override
  Future<Either<Failure, SessionModel>> login(
      {required String email, required String password}) async {
    try {
      if (await testInternet()) {
        final response = await _dioClient.post(
          EndPoints.accountLogin,
          body: {"email": email, "password": password, "deviceToken": ""},
          auth: false,
        );

        if (response.statusCode == StatusCode.ok) {
          final data = response.data;
          final user = UserModel.fromJson(data["user"]);
          final accessToken = data["token"];
          final refreshToken = data["refresh"];

          return right(SessionModel(
              token: accessToken, refreshToken: refreshToken, user: user));
        } else if (response.statusCode == StatusCode.unauthorized) {
          return left(Failure(message: AppString.unAutheriztionStatusError));
        } else if (response.statusCode == StatusCode.serverError) {
          return left(Failure(message: AppString.internalServerError));
        } else {
          return left(Failure(message: AppString.internalServerError));
        }
      } else {
        return left(Failure(message: AppString.internetConnectionError));
      }
    } on ServerException catch (e) {
      return left(Failure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> register({
    required String email,
    required String password,
    required String phone,
    required String firstName,
    required String lastName,
  }) async {
    try {
      if (await testInternet()) {
        final response = await _dioClient.post(
          EndPoints.accountSignup,
          body: {
            "email": email,
            "password": password,
            "first_name": firstName,
            "last_name": lastName,
            "phone": phone,
            "deviceToken": "go"
          },
          auth: false,
        );

        switch (response.statusCode) {
          case StatusCode.created:
            return right(true);

          case StatusCode.badRequest:
            return left(Failure(message: AppString.badRequestStatusError));
          case StatusCode.forbidden:
            return left(Failure(message: AppString.forbiddenStatusError));
          case StatusCode.serverError:
            return left(Failure(message: AppString.internalServerError));
          case StatusCode.unauthorized:
            return left(Failure(message: AppString.unAutheriztionStatusError));

          default:
            return left(Failure(message: AppString.internalServerError));
        }
      } else {
        return left(Failure(message: AppString.internetConnectionError));
      }
    } on ServerException catch (e) {
      return left(Failure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, UserModel>> getUser() async {
    if (await testInternet()) {
      try {
        final response = await _dioClient.get(EndPoints.getUser, auth: true);

        if (response.statusCode == StatusCode.ok) {
          return right(UserModel.fromJson(response.data));
        } else if (response.statusCode == StatusCode.serverError) {
          return left(Failure(message: AppString.internalServerError));
        } else if (response.statusCode == StatusCode.unauthorized) {
          return left(Failure(message: AppString.unAutheriztionStatusError));
        } else {
          return left(Failure(message: AppString.internalServerError));
        }
      } catch (e) {
        return left(Failure(message: AppString.internalServerError));
      }
    } else {
      return left(Failure(message: AppString.internetConnectionError));
    }
  }

  @override
  void logout() {
    _dioClient.logoutUser();
  }

  @override
  bool get isLoggedIn =>
      _storageServices.getValue(AppStorageKey.accessToken) != null;

  @override
  void saveSession(
      {required String token, required String refresh, required int userID}) {
    _storageServices.setValue(AppStorageKey.accessToken, token);
    _storageServices.setValue(AppStorageKey.refreshToken, refresh);
    _storageServices.setValue(AppStorageKey.userID, userID);
  }

  @override
  Future<Either<Failure, bool>> updateProfile(UserModel user) async {
    try {
      if (await testInternet()) {
        final response = await _dioClient.put(
          EndPoints.updateUser,
          body: user.toJson(),
          auth: true,
        );

        switch (response.statusCode) {
          case StatusCode.ok:
            return right(true);

          case StatusCode.badRequest:
            return left(Failure(message: AppString.badRequestStatusError));
          case StatusCode.forbidden:
            return left(Failure(message: AppString.forbiddenStatusError));
          case StatusCode.serverError:
            return left(Failure(message: AppString.internalServerError));
          case StatusCode.unauthorized:
            return left(Failure(message: AppString.unAutheriztionStatusError));

          default:
            return left(Failure(message: AppString.internalServerError));
        }
      } else {
        return left(Failure(message: AppString.internetConnectionError));
      }
    } on ServerException catch (e) {
      return left(Failure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> uploadImageProfile(String pathImg) async {
    try {
      if (await testInternet()) {
        FormData formData = FormData.fromMap({
          "image": await MultipartFile.fromFile(pathImg),
        });
        final response =
            await _dioClient.uploadFile(EndPoints.updateUserImage, formData,
                // {"image": pathImg},
                auth: true);

        switch (response.statusCode) {
          case StatusCode.ok:
            final data = response.data;
            return right(data["data"]["image_url"]);

          case StatusCode.badRequest:
            return left(Failure(message: AppString.badRequestStatusError));
          case StatusCode.forbidden:
            return left(Failure(message: AppString.forbiddenStatusError));
          case StatusCode.serverError:
            return left(Failure(message: AppString.internalServerError));
          case StatusCode.unauthorized:
            return left(Failure(message: AppString.unAutheriztionStatusError));

          default:
            return left(Failure(message: AppString.internalServerError));
        }
      } else {
        return left(Failure(message: AppString.internetConnectionError));
      }
    } on ServerException catch (e) {
      return left(Failure(message: e.message));
    }
  }
}
