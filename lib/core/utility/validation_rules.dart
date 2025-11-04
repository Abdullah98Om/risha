class AppValidationRules {
  static var emailValidation =
      RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");

  static var passwordValidation = RegExp(r'^.{8,}$');
  static var iraqiPhoneValidation = RegExp(r'^(?:\+964|00964|0)?7[0-9]{9}$');
}
