// ignore: non_constant_identifier_names
final BaseLanguageKey = BaseLanguageKeyClass();

class BaseLanguageKeyClass {
  final enterEmail = "enter_email";
  final forgotPasswordContent = "forgot_password_content";
  final changeMobileNumber = "change_Mobile_Number";
  final changeMobileNumberInfo = "change_mobile_number_info";
  final mobile = "mobile";
  final submit = "submit";
  final changePassword = "change_password";
  final passwordShouldNotMatch = "should_not_match";
  final changePasswordContent = "change_password_content";
  final enterPassword = "enter_password";
  final enterNewPassword = "new_enter_password";

  final forgotPassword = "forgot_password";

  static void initLocalization(String Function(String str) tr) {
    _trFunction = tr;
  }

  static String Function(String str) _trFunction = (str) => 'call BaseLanguageKeyClass.initLocalization()';
}

extension $TR on String {
  String get tr1 => BaseLanguageKeyClass._trFunction(this);
}
