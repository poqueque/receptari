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
  String get mine => 'Mis recetas';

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
  String get servingsTitle => 'Raciones';

  @override
  String servings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String favoriteRemoved(String title) {
    return 'Has quitado $title de favoritas';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Idioma del sistema';

  @override
  String get about => 'Acerca de Receptari';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get recipesLoadError => 'No se han podido cargar las recetas';

  @override
  String get retry => 'Reintentar';

  @override
  String get filterByCategory => 'Filtrar por categoría';

  @override
  String get favoriteCount => 'Recetas favoritas';

  @override
  String get searchHint => 'Busca una receta o un ingrediente';

  @override
  String get clearSearch => 'Borrar la búsqueda';

  @override
  String get noRecipesFound => 'No hemos encontrado ninguna receta';

  @override
  String get categories => 'Categorías';

  @override
  String get categoriesLoadError => 'No se han podido cargar las categorías';

  @override
  String get clearFavorites => 'Vaciar favoritas';

  @override
  String get clearFavoritesQuestion =>
      '¿Quieres quitar todas las recetas de favoritas?';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get clear => 'VACIAR';

  @override
  String get noFavorites => 'Todavía no tienes ninguna receta favorita';

  @override
  String get myRecipes => 'Mis recetas';

  @override
  String get newRecipe => 'Nueva receta';

  @override
  String get noMyRecipes => 'Todavía no has creado ninguna receta';

  @override
  String get createRecipe => 'Crear una receta';

  @override
  String get pickPhoto => 'Elegir una foto';

  @override
  String get errorEmptyTitle => 'El título no puede estar vacío';

  @override
  String get errorShortTitle =>
      'El título es demasiado corto. Debe tener al menos 3 caracteres';

  @override
  String get errorEmptyCategory => 'Debes seleccionar una categoría';

  @override
  String get description => 'Descripción';

  @override
  String get minutes => 'Minutos';

  @override
  String get helperIngredient => 'Un ingrediente por línea';

  @override
  String get errorEmptyIngredients =>
      'Debes introducir al menos un ingrediente';

  @override
  String get helperStep => 'Un paso por línea';

  @override
  String get errorEmptySteps => 'Debes introducir al menos un paso';

  @override
  String get save => 'Guardar';

  @override
  String get recipeSaved => 'Receta guardada';

  @override
  String get errorSavingRecipe => 'Error guardando la receta';

  @override
  String get discard => 'Descartar';

  @override
  String get confirmDiscard => '¿Seguro que quieres descartar la receta?';

  @override
  String get continueText => 'Continuar';

  @override
  String get errorNotNumber => 'El valor debe ser un número';

  @override
  String errorBetween(int min, int max) {
    return 'El valor debe estar entre $min y $max';
  }

  @override
  String get initializingDatabase => 'Inicializando base de datos...';

  @override
  String get loadingFavorites => 'Cargando favoritas...';

  @override
  String get initializingBackend => 'Inicializando backend...';

  @override
  String get newRecipeAlerts => 'Avisos de recetas nuevas';
}
