import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('en'),
    Locale('es'),
  ];

  /// Pestanya amb totes les receptes
  ///
  /// In ca, this message translates to:
  /// **'Totes'**
  String get all;

  /// No description provided for @favorites.
  ///
  /// In ca, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// Pestanya amb les receptes que ha creat l'usuari
  ///
  /// In ca, this message translates to:
  /// **'Les meves'**
  String get mine;

  /// No description provided for @addFavorite.
  ///
  /// In ca, this message translates to:
  /// **'Afegir a les favorites'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In ca, this message translates to:
  /// **'Treure de les favorites'**
  String get removeFavorite;

  /// No description provided for @recipeLoadError.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha pogut carregar la recepta'**
  String get recipeLoadError;

  /// No description provided for @share.
  ///
  /// In ca, this message translates to:
  /// **'Compartir'**
  String get share;

  /// No description provided for @videos.
  ///
  /// In ca, this message translates to:
  /// **'Vídeos'**
  String get videos;

  /// No description provided for @ingredients.
  ///
  /// In ca, this message translates to:
  /// **'Ingredients'**
  String get ingredients;

  /// No description provided for @preparation.
  ///
  /// In ca, this message translates to:
  /// **'Preparació'**
  String get preparation;

  /// No description provided for @duration.
  ///
  /// In ca, this message translates to:
  /// **'{minutes} min'**
  String duration(int minutes);

  /// No description provided for @servingsTitle.
  ///
  /// In ca, this message translates to:
  /// **'Racions'**
  String get servingsTitle;

  /// No description provided for @servings.
  ///
  /// In ca, this message translates to:
  /// **'{count, plural, =1{1 persona} other{{count} persones}}'**
  String servings(int count);

  /// No description provided for @favoriteRemoved.
  ///
  /// In ca, this message translates to:
  /// **'Has tret {title} de les favorites'**
  String favoriteRemoved(String title);

  /// No description provided for @undo.
  ///
  /// In ca, this message translates to:
  /// **'Desfer'**
  String get undo;

  /// No description provided for @language.
  ///
  /// In ca, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @systemLanguage.
  ///
  /// In ca, this message translates to:
  /// **'Idioma del sistema'**
  String get systemLanguage;

  /// No description provided for @about.
  ///
  /// In ca, this message translates to:
  /// **'Sobre el Receptari'**
  String get about;

  /// No description provided for @signOut.
  ///
  /// In ca, this message translates to:
  /// **'Tancar la sessió'**
  String get signOut;

  /// No description provided for @recipesLoadError.
  ///
  /// In ca, this message translates to:
  /// **'No s\'han pogut carregar les receptes'**
  String get recipesLoadError;

  /// No description provided for @retry.
  ///
  /// In ca, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @filterByCategory.
  ///
  /// In ca, this message translates to:
  /// **'Filtrar per categoria'**
  String get filterByCategory;

  /// Text per al lector de pantalla del comptador de favorites
  ///
  /// In ca, this message translates to:
  /// **'Receptes favorites'**
  String get favoriteCount;

  /// No description provided for @searchHint.
  ///
  /// In ca, this message translates to:
  /// **'Cerca una recepta o un ingredient'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In ca, this message translates to:
  /// **'Esborrar la cerca'**
  String get clearSearch;

  /// No description provided for @noRecipesFound.
  ///
  /// In ca, this message translates to:
  /// **'No hem trobat cap recepta'**
  String get noRecipesFound;

  /// No description provided for @categories.
  ///
  /// In ca, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @categoriesLoadError.
  ///
  /// In ca, this message translates to:
  /// **'No s\'han pogut carregar les categories'**
  String get categoriesLoadError;

  /// No description provided for @clearFavorites.
  ///
  /// In ca, this message translates to:
  /// **'Buidar les favorites'**
  String get clearFavorites;

  /// No description provided for @clearFavoritesQuestion.
  ///
  /// In ca, this message translates to:
  /// **'Vols treure totes les receptes de les favorites?'**
  String get clearFavoritesQuestion;

  /// No description provided for @cancel.
  ///
  /// In ca, this message translates to:
  /// **'CANCEL·LAR'**
  String get cancel;

  /// Botó del diàleg que treu totes les receptes de les favorites
  ///
  /// In ca, this message translates to:
  /// **'BUIDAR'**
  String get clear;

  /// No description provided for @noFavorites.
  ///
  /// In ca, this message translates to:
  /// **'Encara no tens cap recepta favorita'**
  String get noFavorites;

  /// No description provided for @myRecipes.
  ///
  /// In ca, this message translates to:
  /// **'Les meves receptes'**
  String get myRecipes;

  /// No description provided for @newRecipe.
  ///
  /// In ca, this message translates to:
  /// **'Nova recepta'**
  String get newRecipe;

  /// No description provided for @noMyRecipes.
  ///
  /// In ca, this message translates to:
  /// **'Encara no has creat cap recepta'**
  String get noMyRecipes;

  /// No description provided for @createRecipe.
  ///
  /// In ca, this message translates to:
  /// **'Crear una recepta'**
  String get createRecipe;

  /// No description provided for @pickPhoto.
  ///
  /// In ca, this message translates to:
  /// **'Escollir una foto'**
  String get pickPhoto;

  /// Missatge d'error quan el títol de la recepta està buit
  ///
  /// In ca, this message translates to:
  /// **'El títol no pot estar buit'**
  String get errorEmptyTitle;

  /// Missatge d'error quan el títol de la recepta és massa curt
  ///
  /// In ca, this message translates to:
  /// **'El títol és massa curt. Com a mínim ha de tenir 3 caracters'**
  String get errorShortTitle;

  /// No description provided for @errorEmptyCategory.
  ///
  /// In ca, this message translates to:
  /// **'Has de seleccionar una categoria'**
  String get errorEmptyCategory;

  /// No description provided for @description.
  ///
  /// In ca, this message translates to:
  /// **'Descripció'**
  String get description;

  /// No description provided for @minutes.
  ///
  /// In ca, this message translates to:
  /// **'Minuts'**
  String get minutes;

  /// No description provided for @helperIngredient.
  ///
  /// In ca, this message translates to:
  /// **'Un ingredient per línia'**
  String get helperIngredient;

  /// No description provided for @errorEmptyIngredients.
  ///
  /// In ca, this message translates to:
  /// **'Has d\'introduïr al menys un ingredient'**
  String get errorEmptyIngredients;

  /// No description provided for @helperStep.
  ///
  /// In ca, this message translates to:
  /// **'Un pas a cada línia'**
  String get helperStep;

  /// No description provided for @errorEmptySteps.
  ///
  /// In ca, this message translates to:
  /// **'Has d\'introduïr al menys un pas'**
  String get errorEmptySteps;

  /// No description provided for @save.
  ///
  /// In ca, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @recipeSaved.
  ///
  /// In ca, this message translates to:
  /// **'Recepta guardada'**
  String get recipeSaved;

  /// No description provided for @errorSavingRecipe.
  ///
  /// In ca, this message translates to:
  /// **'Error guardant la recepta'**
  String get errorSavingRecipe;

  /// No description provided for @discard.
  ///
  /// In ca, this message translates to:
  /// **'Descartar'**
  String get discard;

  /// No description provided for @confirmDiscard.
  ///
  /// In ca, this message translates to:
  /// **'Segur que vols descartar la recepta?'**
  String get confirmDiscard;

  /// No description provided for @continueText.
  ///
  /// In ca, this message translates to:
  /// **'Continuar'**
  String get continueText;

  /// No description provided for @errorNotNumber.
  ///
  /// In ca, this message translates to:
  /// **'El valor introduït no és un número'**
  String get errorNotNumber;

  /// No description provided for @errorBetween.
  ///
  /// In ca, this message translates to:
  /// **'El valor introduït ha d\'estar entre {min} i {max}'**
  String errorBetween(int min, int max);

  /// No description provided for @initializingDatabase.
  ///
  /// In ca, this message translates to:
  /// **'Inicialitzant base de dades...'**
  String get initializingDatabase;

  /// No description provided for @loadingFavorites.
  ///
  /// In ca, this message translates to:
  /// **'Carregant favorits...'**
  String get loadingFavorites;

  /// No description provided for @initializingBackend.
  ///
  /// In ca, this message translates to:
  /// **'Inicialitzant backend...'**
  String get initializingBackend;

  /// No description provided for @newRecipeAlerts.
  ///
  /// In ca, this message translates to:
  /// **'Avisos de receptes noves'**
  String get newRecipeAlerts;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ca', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
