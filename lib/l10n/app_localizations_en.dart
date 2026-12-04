// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get all => 'All';

  @override
  String get favorites => 'Favorites';

  @override
  String get mine => 'My Recipes';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get recipeLoadError => 'The recipe couldn\'t be loaded';

  @override
  String get share => 'Share';

  @override
  String get videos => 'Videos';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get preparation => 'Preparation';

  @override
  String duration(int minutes) {
    return '$minutes min';
  }

  @override
  String servings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'System language';

  @override
  String get about => 'About Receptari';

  @override
  String get signOut => 'Sign out';
}
