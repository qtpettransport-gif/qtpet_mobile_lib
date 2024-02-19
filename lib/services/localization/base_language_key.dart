// ignore: non_constant_identifier_names
final BaseLanguageKey = BaseLanguageKeyClass();

class BaseLanguageKeyClass {
  final changeMobileNumber = "change_Mobile_Number";
  final changeMobileNumberInfo = "change_mobile_number_info";
  final mobile = "mobile";
  final submit = "submit";

  static void initLocalization(String Function(String str) tr) {
    _trFunction=tr;
  }
  static String Function(String str) _trFunction=(str) => 'call BaseLanguageKeyClass.initLocalization()';
}
extension $TR on String{
  String get tr1=>BaseLanguageKeyClass._trFunction(this);
}