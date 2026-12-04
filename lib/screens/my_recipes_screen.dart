import 'package:flutter/material.dart';
import 'package:receptari/models/recipe.dart';
import 'package:receptari/l10n/app_localizations.dart';
import 'package:receptari/repositories/firebase_recipe_repository.dart';
import 'package:receptari/repositories/recipe_repository.dart';
import 'package:receptari/screens/new_recipe_screen.dart';
import 'package:receptari/widgets/empty_state.dart';
import 'package:receptari/widgets/recipe_grid.dart';

class MyRecipesScreen extends StatefulWidget {
  const MyRecipesScreen({super.key});

  @override
  State<MyRecipesScreen> createState() => _MyRecipesScreenState();
}

class _MyRecipesScreenState extends State<MyRecipesScreen> {
  late Future<List<Recipe>> myRecipesFuture;
  final RecipeRepository recipeRepository = FirebaseRecipeRepository();

  @override
  void initState() {
    super.initState();
    myRecipesFuture = recipeRepository.getMyRecipes();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.mine)),
      floatingActionButton: FloatingActionButton(
        onPressed: newRecipe,
        child: Icon(Icons.add),
      ),
      body: Center(
        child: FutureBuilder(
          future: myRecipesFuture,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return EmptyState(
                icon: Icons.error,
                message: l.recipesLoadError,
              );
            }
            if (!snapshot.hasData) {
              return CircularProgressIndicator();
            }
            final List<Recipe> recipes = snapshot.data!;
            if (recipes.isEmpty) {
              return EmptyState(
                message: l.noMyRecipes,
                icon: Icons.menu_book_outlined,
                action: ElevatedButton(
                  onPressed: newRecipe,
                  child: Text(l.createRecipe),
                ),
              );
            } else {
              return RecipeGrid(filteredRecipes: recipes);
            }
          },
        ),
      ),
    );
  }

  Future<void> newRecipe() async {
    var saved = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NewRecipeScreen()),
    );
    if (saved == true) {
      myRecipesFuture = recipeRepository.getMyRecipes();
      setState(() {});
    }
  }
}
