class EndPoints {
  static const String baseUrl = "http://10.0.2.2:8000";
/////////////////////////////////
  /// Products And Sections
  static const String productApiUrl = "$baseUrl/products/";
  static const String sectionApiUrl = "${productApiUrl}sections/";

  static const String productsByIds = "$productApiUrl" "products-by-ids/";

  static const String productsStar = "$productApiUrl" "star/";

  /////////////////////////////////
  /// Orders
  static const String orderApiUrl = "$baseUrl/orders/";
  static const String createOrderUrl = "${orderApiUrl}create/";
  static String deleteOrderUrl(int orderId) {
    return "$orderApiUrl$orderId/delete/";
  }

  static const String countriesUrl = "${orderApiUrl}delivery/";

  /////////////////////////////////
  /// Community
  static const String communityApiUrl = "$baseUrl/communities/";

  ///////////////////////////////////////////
  /// User Account

  static const String account = "$baseUrl/account/";
  static const String accountLogin = "${account}login/";
  static const String accountSignup = "${account}signup/";
  static const String getUser = "${account}user_info/";
  static const String updateUser = "${account}updateUser/";
  static const String updateUserImage = "${account}update_image_user/";

  static const String accountRefreshToken = "${accountToken}refresh/";
  static const String accountToken = "${account}token/"; // same login
  ////////////////////////////////////////////////////////////
  ///
}
