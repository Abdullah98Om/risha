import 'package:risha/core/utility/app_string.dart';

class Failure {
  final String message;
  Failure({this.message = AppString.internalServerError});
}
