import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:receptari/screens/about_screen.dart';
import 'package:receptari/screens/splash_screen.dart';
import 'package:receptari/styles/app_styles.dart';

class AppDrawer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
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
            title: Text("Sobre el receptari"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutScreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text("Tancar sessió"),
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
