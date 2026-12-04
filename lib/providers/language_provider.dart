import 'package:flutter/material.dart';
import 'package:receptari/services/preferences.dart';

class LanguageProvider extends ChangeNotifier {
  String? language;

  void setLanguage(String? newLanguage) {
    language = newLanguage;
    Preferences.instance.language = newLanguage;
    notifyListeners();
  }

  void init() {
    language = Preferences.instance.language;
    notifyListeners();
  }
}
