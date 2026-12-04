// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get all => 'Todas';

  @override
  String get favorites => 'Favoritas';

  @override
  String get mine => 'Mis Recetas';

  @override
  String get addFavorite => 'Añadir a favoritas';

  @override
  String get removeFavorite => 'Quitar de favoritas';

  @override
  String get recipeLoadError => 'No se ha podido cargar la receta';

  @override
  String get share => 'Compartir';

  @override
  String get videos => 'Vídeos';

  @override
  String get ingredients => 'Ingredientes';

  @override
  String get preparation => 'Preparación';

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
  String get about => 'Acerca de Receptari';

  @override
  String get signOut => 'Cerrar sesión';
}
