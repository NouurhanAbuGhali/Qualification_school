import 'dart:ui';

import 'package:get/get.dart';
import 'package:muli_project_managmenet/config/localization/ar_AR/ar_ar_localization.dart';
import 'package:muli_project_managmenet/config/localization/en_US/en_us_localization.dart';
import 'package:muli_project_managmenet/core/sharedPrefence/sharedPreference.dart';

class LocalizationService extends Translations {
  LocalizationService._();

  static LocalizationService? _instance;

  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {"en_US": enUs, "ar_AR": arAR};

  static LocalizationService getInstance() {
    _instance ??= LocalizationService._();
    return _instance!;
  }

  static Locale defualtLanguage =
      supportedLanguage[MySharedPreference.gettypelanguage() ?? "ar"]!;
  //
  static Map<String, Locale> supportedLanguage = {
    "en": const Locale("en", "US"),
    "ar": const Locale("ar", "AR"),
  };
}
