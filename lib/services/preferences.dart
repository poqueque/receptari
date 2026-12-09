import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static final Preferences _instance = Preferences._internal();
  factory Preferences() => _instance;
  Preferences._internal();
  static Preferences get instance => _instance;

  late SharedPreferencesWithCache prefs;

  Future<void> init() async {
    prefs = await SharedPreferencesWithCache.create(
      cacheOptions: SharedPreferencesWithCacheOptions(),
    );
  }

  String? get category => prefs.getString('category');

  set category(String? category) {
    if (category == null) {
      prefs.remove('category');
    } else {
      prefs.setString('category', category);
    }
  }

  String? get language => prefs.getString('language');

  set language(String? language) {
    if (language == null) {
      prefs.remove('language');
    } else {
      prefs.setString('language', language);
    }
  }

  bool get newRecipeMessages => prefs.getBool('new_recipe_messages') ?? false;

  set newRecipeMessages(bool newRecipeMessages) {
    prefs.setBool('new_recipe_messages', newRecipeMessages);
  }
}
