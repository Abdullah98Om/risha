import 'package:risha/model/user/user_model.dart';

class SessionModel {
  final String token, refreshToken;
  final UserModel user;

  SessionModel(
      {required this.token, required this.refreshToken, required this.user});
}
