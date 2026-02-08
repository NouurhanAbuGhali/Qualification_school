import 'package:muli_project_managmenet/core/constant/constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MySharedPreference {
  MySharedPreference._();

  static late SharedPreferences _sharedPreference;

  static Future<void> init() async {
    _sharedPreference = await SharedPreferences.getInstance();
  }
  //
  // static Future<void> saveUser(SignInResponse signInResponse) async {
  //   var json = SignInResponse.signInResponseToJson(signInResponse);
  //   await _sharedPreference.setString(user_model, json);
  // }
  //
  // static SignInResponse? getUser() {
  //   var json = _sharedPreference.getString(user_model);
  //   return json != null ? SignInResponse.signInResponseFromJson(json) : null;
  // }

  //

  static Future<void>? setIsLogin(bool isAuth) async {
    await _sharedPreference.setBool(isLogin, isAuth);
  }

  static bool? getIsLogIn() {
    bool? isAuth = _sharedPreference.getBool(isLogin);
    return isAuth;
  }

  static Future<void>? setIsFirst(bool isAuth) async {
    await _sharedPreference.setBool(isFirst, isAuth);
  }

  static bool? getIsFirst() {
    bool? isAuth = _sharedPreference.getBool(isFirst);
    return isAuth;
  }

  // static Future<void>? saveStudentsEvalution(List studentEvaluation) {
  //   var json = _sharedPreference.setStringList("Student", studentEvaluation);
  // }

  static Future<void>? setTheme(bool themeDataMode) {
    var json = _sharedPreference.setBool(themeData, themeDataMode);
  }

  static bool? isLightTheme() {
    bool? themeMode = _sharedPreference.getBool(themeData);
    return themeMode;
  }

  static Future<void>? setTypeLanguage(String typeLang) async {
    await _sharedPreference.setString(ArabicLan, typeLang);
  }

  static String? gettypelanguage() {
    String? typelang = _sharedPreference.getString(ArabicLan);
    return typelang;
  }
}
