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
  String get mine => 'My recipes';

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
  String get servingsTitle => 'Servings';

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
  String favoriteRemoved(String title) {
    return 'You removed $title from favorites';
  }

  @override
  String get undo => 'Undo';

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'System language';

  @override
  String get about => 'About Receptari';

  @override
  String get signOut => 'Sign out';

  @override
  String get recipesLoadError => 'The recipes couldn\'t be loaded';

  @override
  String get retry => 'Retry';

  @override
  String get filterByCategory => 'Filter by category';

  @override
  String get favoriteCount => 'Favorite recipes';

  @override
  String get searchHint => 'Search for a recipe or an ingredient';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get noRecipesFound => 'We couldn\'t find any recipes';

  @override
  String get categories => 'Categories';

  @override
  String get categoriesLoadError => 'The categories couldn\'t be loaded';

  @override
  String get clearFavorites => 'Clear favorites';

  @override
  String get clearFavoritesQuestion =>
      'Do you want to remove all recipes from your favorites?';

  @override
  String get cancel => 'CANCEL';

  @override
  String get clear => 'CLEAR';

  @override
  String get noFavorites => 'You don\'t have any favorite recipes yet';

  @override
  String get myRecipes => 'My recipes';

  @override
  String get newRecipe => 'New recipe';

  @override
  String get noMyRecipes => 'You haven\'t created any recipes yet';

  @override
  String get createRecipe => 'Create a recipe';

  @override
  String get pickPhoto => 'Pick a photo';

  @override
  String get errorEmptyTitle => 'The title cannot be empty';

  @override
  String get errorShortTitle =>
      'The title is too short. It must have at least 3 characters';

  @override
  String get errorEmptyCategory => 'You must select a category';

  @override
  String get description => 'Description';

  @override
  String get minutes => 'Minutes';

  @override
  String get helperIngredient => 'One ingredient per line';

  @override
  String get errorEmptyIngredients => 'You must enter at least one ingredient';

  @override
  String get helperStep => 'One step per line';

  @override
  String get errorEmptySteps => 'You must enter at least one step';

  @override
  String get save => 'Save';

  @override
  String get recipeSaved => 'Recipe saved';

  @override
  String get errorSavingRecipe => 'Error saving the recipe';

  @override
  String get discard => 'Discard';

  @override
  String get confirmDiscard => 'Are you sure you want to discard the recipe?';

  @override
  String get continueText => 'Continue';

  @override
  String get errorNotNumber => 'The value must be a number';

  @override
  String errorBetween(int min, int max) {
    return 'The value must be between $min and $max';
  }

  @override
  String get initializingDatabase => 'Initializing database...';

  @override
  String get loadingFavorites => 'Loading favorites...';

  @override
  String get initializingBackend => 'Initializing backend...';

  @override
  String get newRecipeAlerts => 'New recipe alerts';
}
