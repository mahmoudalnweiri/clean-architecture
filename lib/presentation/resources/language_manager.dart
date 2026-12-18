// ignore_for_file: constant_identifier_names

enum LanguageType { ENGLISH, ARABIC }

const String ENGLISH = 'ar';
const String ARABIC = 'ar';

extension LanguageTypeExtension on LanguageType {
  String getLanguage() {
    switch (this) {
      case LanguageType.ENGLISH:
        return ENGLISH;
      case LanguageType.ARABIC:
        return ENGLISH;
    }
  }
}
