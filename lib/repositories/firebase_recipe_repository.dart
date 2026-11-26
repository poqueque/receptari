import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diacritic/diacritic.dart';
import 'package:receptari/models/category.dart';
import 'package:receptari/models/recipe.dart';
import 'package:receptari/models/recipe_detail.dart';
import 'package:receptari/repositories/recipe_repository.dart';

class FirebaseRecipeRepository extends RecipeRepository {
  final firestore = FirebaseFirestore.instance;

  @override
  Future<List<Category>> getCategories() async {
    final snapshot = await firestore
        .collection('categories')
        .orderBy('name')
        .get();
    return snapshot.docs.map((doc) => Category.fromJson(doc.data())).toList();
  }

  @override
  Future<RecipeDetail> getRecipe(int i) async {
    final snapshot = await firestore.collection('recipes').doc("$i").get();
    return RecipeDetail.fromJson(snapshot.data()!);
  }

  @override
  Future<List<Recipe>> getRecipes(String query, String? category) async {
    Query<Map<String, dynamic>> reference = firestore.collection('recipes');
    if (category != null){
      reference = reference.where('categoryId', isEqualTo: category);
    }
    if (query.isNotEmpty){
      final words = removeDiacritics(query.toLowerCase()).split(" ");
      reference = reference.where('searchWords', arrayContainsAny: words);
    }
   
    return toRecipes(await reference.get());
  }

  List<Recipe> toRecipes(QuerySnapshot<Map<String, dynamic>> snapshot) {
    final List<Recipe> recipeList = [];
    for (final doc in snapshot.docs) {
      final recipe = Recipe.fromJson({
        ...doc.data(),
        'imageUrl': doc['thumbnailUrl'],
      });
      recipeList.add(recipe);
    }
    return recipeList;
  }

  @override
  Stream<RecipeDetail> watchRecipe(int i) {
    final snapshots = firestore.collection('recipes').doc('$i').snapshots();
    return snapshots.map((snapshot) => RecipeDetail.fromJson(snapshot.data()!));
  }
}
