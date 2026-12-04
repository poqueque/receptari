// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get all => 'Totes';

  @override
  String get favorites => 'Favorites';

  @override
  String get mine => 'Les meves';

  @override
  String get addFavorite => 'Afegir a les favorites';

  @override
  String get removeFavorite => 'Treure de les favorites';

  @override
  String get recipeLoadError => 'No s\'ha pogut carregar la recepta';

  @override
  String get share => 'Compartir';

  @override
  String get videos => 'Vídeos';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get preparation => 'Preparació';

  @override
  String duration(int minutes) {
    return '$minutes min';
  }

  @override
  String servings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persones',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Idioma del sistema';

  @override
  String get about => 'Sobre el Receptari';

  @override
  String get signOut => 'Tancar la sessió';
}
