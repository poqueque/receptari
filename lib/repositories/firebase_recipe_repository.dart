import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diacritic/diacritic.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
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
    if (category != null) {
      reference = reference.where('categoryId', isEqualTo: category);
    }
    if (query.isNotEmpty) {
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

  @override
  Future<List<Recipe>> getMyRecipes() async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    Query<Map<String, dynamic>> reference = firestore
        .collection('recipes')
        .where('userId', isEqualTo: userId);
    return toRecipes(await reference.get());
  }

  @override
  Future<void> addRecipe(RecipeDetail recipeDetail, String categoryId) async {
    var searchText = recipeDetail.title;
    for (final ingredient in recipeDetail.ingredients) {
      searchText += " ${ingredient.name}";
    }
    searchText = removeDiacritics(searchText.toLowerCase());
    final List<String> words = searchText.split(' ');

    await firestore.collection('recipes').doc("${recipeDetail.id}").set({
      ...recipeDetail.toJson(),
      'searchWords': words,
      'categoryId': categoryId,
      'thumbnailUrl': recipeDetail.imageUrl,
      'userId': FirebaseAuth.instance.currentUser!.uid,
    });
  }

  @override
  Future<String> uploadPhoto(String path, int recipeId) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final ref = FirebaseStorage.instance.ref('photos/$userId/$recipeId.jpg');
    await ref.putFile(File(path));
    return ref.getDownloadURL();
  }

  @override
  Future<Recipe> getRecipeSummary(int id) async {
    final doc = await FirebaseFirestore.instance.collection('recipes').doc('$id').get();
    return Recipe.fromJson(doc.data()!);
  }
}
