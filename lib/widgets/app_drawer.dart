import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:receptari/l10n/app_localizations.dart';
import 'package:receptari/providers/language_provider.dart';
import 'package:receptari/screens/about_screen.dart';
import 'package:receptari/screens/splash_screen.dart';
import 'package:receptari/styles/app_styles.dart';

class AppDrawer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final user = FirebaseAuth.instance.currentUser;
    return Drawer(
      child: ListView(
        padding: .zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppStyles.primary),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text("Receptari", style: AppStyles.mainTitle),
                Text(user?.email ?? "---", style: AppStyles.statusText),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text(l.about),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutScreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.language),
            title: Text(l.language),
            onTap: () {
              Navigator.pop(context);
              showLanguages(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text(l.signOut),
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => SplashScreen()),
                (route) => false,
              );
            },
          ),
          // ListTile(
          //   leading: Icon(Icons.cloud_upload),
          //   title: Text("Importar les receptes"),
          //   onTap: importRecipes,
          // ),
        ],
      ),
    );
  }

  void showLanguages(BuildContext context) {
    final l = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      builder: ((context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: .min,
              children: [
                languageTile(context, null, l.systemLanguage),
                languageTile(context, 'ca', 'Català'),
                languageTile(context, 'es', 'Español'),
                languageTile(context, 'en', 'English'),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget languageTile(
    BuildContext context,
    String? languageCode,
    String languageName,
  ) {
    final selectedLanguage = context.watch<LanguageProvider>().language;
    return ListTile(
      title: Text(languageName),
      trailing: (selectedLanguage == languageCode)
          ? Icon(Icons.check, color: Colors.green)
          : null,
      onTap: () {
        context.read<LanguageProvider>().setLanguage(languageCode);
        Navigator.pop(context);
      },
    );
  }

  // Future<void> importRecipes() async {
  //   final apiRepositori = ApiRecipeRepository();
  //   final firestore = FirebaseFirestore.instance;
  //   final categories = await apiRepositori.getCategories();

  //   for (final category in categories) {
  //     firestore
  //         .collection('categories')
  //         .doc(category.id)
  //         .set(category.toJson());
  //     final recipes = await apiRepositori.getRecipes('', category.id);
  //     for (final recipe in recipes) {
  //       final RecipeDetail detail = await apiRepositori.getRecipe(recipe.id);
  //       var searchText = detail.title;
  //       for (final ingredient in detail.ingredients) {
  //         searchText += " ${ingredient.name}";
  //       }
  //       searchText = removeDiacritics(searchText.toLowerCase());
  //       final List<String> words = searchText.split(' ');

  //       firestore.collection('recipes').doc("${recipe.id}").set({
  //         ...detail.toJson(),
  //         'categoryId': category.id,
  //         'thumbnailUrl': recipe.imageUrl,
  //         'searchWords': words,
  //       });
  //       debugPrint('Importada receta: ${recipe.title}');
  //     }
  //   }

  //   debugPrint("Importación finalizada");
  // }
}
