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
  String get servingsTitle => 'Racions';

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
  String favoriteRemoved(String title) {
    return 'Has tret $title de les favorites';
  }

  @override
  String get undo => 'Desfer';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Idioma del sistema';

  @override
  String get about => 'Sobre el Receptari';

  @override
  String get signOut => 'Tancar la sessió';

  @override
  String get recipesLoadError => 'No s\'han pogut carregar les receptes';

  @override
  String get retry => 'Reintentar';

  @override
  String get filterByCategory => 'Filtrar per categoria';

  @override
  String get favoriteCount => 'Receptes favorites';

  @override
  String get searchHint => 'Cerca una recepta o un ingredient';

  @override
  String get clearSearch => 'Esborrar la cerca';

  @override
  String get noRecipesFound => 'No hem trobat cap recepta';

  @override
  String get categories => 'Categories';

  @override
  String get categoriesLoadError => 'No s\'han pogut carregar les categories';

  @override
  String get clearFavorites => 'Buidar les favorites';

  @override
  String get clearFavoritesQuestion =>
      'Vols treure totes les receptes de les favorites?';

  @override
  String get cancel => 'CANCEL·LAR';

  @override
  String get clear => 'BUIDAR';

  @override
  String get noFavorites => 'Encara no tens cap recepta favorita';

  @override
  String get myRecipes => 'Les meves receptes';

  @override
  String get newRecipe => 'Nova recepta';

  @override
  String get noMyRecipes => 'Encara no has creat cap recepta';

  @override
  String get createRecipe => 'Crear una recepta';

  @override
  String get pickPhoto => 'Escollir una foto';

  @override
  String get errorEmptyTitle => 'El títol no pot estar buit';

  @override
  String get errorShortTitle =>
      'El títol és massa curt. Com a mínim ha de tenir 3 caracters';

  @override
  String get errorEmptyCategory => 'Has de seleccionar una categoria';

  @override
  String get description => 'Descripció';

  @override
  String get minutes => 'Minuts';

  @override
  String get helperIngredient => 'Un ingredient per línia';

  @override
  String get errorEmptyIngredients => 'Has d\'introduïr al menys un ingredient';

  @override
  String get helperStep => 'Un pas a cada línia';

  @override
  String get errorEmptySteps => 'Has d\'introduïr al menys un pas';

  @override
  String get save => 'Guardar';

  @override
  String get recipeSaved => 'Recepta guardada';

  @override
  String get errorSavingRecipe => 'Error guardant la recepta';

  @override
  String get discard => 'Descartar';

  @override
  String get confirmDiscard => 'Segur que vols descartar la recepta?';

  @override
  String get continueText => 'Continuar';

  @override
  String get errorNotNumber => 'El valor introduït no és un número';

  @override
  String errorBetween(int min, int max) {
    return 'El valor introduït ha d\'estar entre $min i $max';
  }

  @override
  String get initializingDatabase => 'Inicialitzant base de dades...';

  @override
  String get loadingFavorites => 'Carregant favorits...';

  @override
  String get initializingBackend => 'Inicialitzant backend...';

  @override
  String get newRecipeAlerts => 'Avisos de receptes noves';
}
