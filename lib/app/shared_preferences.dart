// ignore_for_file: constant_identifier_names

import 'package:clean_archiricture_app/presentation/resources/language_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String LANGUAGE = 'PREFS_KEY_LANG';

class SharedPrefs {
  final SharedPreferences _sharedPrefs;

  SharedPrefs({required this._sharedPrefs});

  String? getAppLanguage() {
    final String? appLanguage = _sharedPrefs.getString(LANGUAGE);

    if (appLanguage != null && appLanguage.isNotEmpty) {
      return appLanguage;
    }

    return LanguageType.ENGLISH.getLanguage();
  }
}
