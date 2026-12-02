import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:receptari/models/recipe_detail.dart';
import 'package:receptari/providers/favorites_provider.dart';
import 'package:receptari/repositories/firebase_recipe_repository.dart';
import 'package:receptari/repositories/recipe_repository.dart';
import 'package:receptari/styles/app_styles.dart';
import 'package:receptari/widgets/cooking_timer.dart';
import 'package:receptari/widgets/icon_text.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';

class RecipeDetailScreen extends StatefulWidget {
  const RecipeDetailScreen({super.key, required this.recipe});

  final Recipe recipe;

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  late Stream<RecipeDetail> recipeStream;
  final RecipeRepository recipeRepository = FirebaseRecipeRepository();

  @override
  void initState() {
    super.initState();
    recipeStream = loadRecipeDetail();
  }

  Stream<RecipeDetail> loadRecipeDetail() {
    return recipeRepository.watchRecipe(widget.recipe.id);
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<FavoritesProvider>().favorites.contains(
      widget.recipe,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Receptari"),
        actions: [
          IconButton(
            tooltip: isFavorite ? "Treure de favorites" : "Afegir a favorites",
            onPressed: () {
              context.read<FavoritesProvider>().toggleFavorite(widget.recipe);
              setState(() {});
            },
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: recipeStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error carregant la recepta"));
          }
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final RecipeDetail recipeDetail = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Stack(
                  children: [
                    Image.network(
                      recipeDetail.imageUrl,
                      height: 250,
                      width: .infinity,
                      fit: .cover,
                      errorBuilder: (context, error, stackTrace) {
                        return SizedBox(
                          height: 250,
                          width: .infinity,
                          child: Icon(Icons.image_not_supported, size: 96),
                        );
                      },
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: AppStyles.imageShade,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 16,
                      child: Text(
                        recipeDetail.title,
                        style: AppStyles.mainTitle,
                      ),
                    ),
                    Positioned(
                      left: 16,
                      top: 16,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppStyles.tagBackground,
                          borderRadius: .circular(16),
                        ),
                        child: Text(recipeDetail.category),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: .all(16),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceEvenly,
                        children: [
                          IconText(
                            icon: Icons.timer_outlined,
                            text: '${recipeDetail.minutes} min',
                          ),
                          IconText(
                            icon: Icons.people_outline,
                            text: '${recipeDetail.servings} persones',
                          ),
                        ],
                      ),
                      AppStyles.mediumSeparator,
                      Row(
                        mainAxisAlignment: .center,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () {
                              shareRecipe(recipeDetail);
                            },
                            icon: Icon(Icons.share),
                            label: Text("Compartir"),
                          ),
                          AppStyles.smallSeparator,
                          OutlinedButton.icon(
                            onPressed: () {
                              openVideos(recipeDetail);
                            },
                            icon: Icon(Icons.play_circle_outlined),
                            label: Text("Vídeos"),
                          ),
                        ],
                      ),
                      AppStyles.bigSeparator,
                      CookingTimer(
                        minutes: recipeDetail.minutes,
                        title: recipeDetail.title,
                      ),
                      AppStyles.mediumSeparator,
                      Text("Ingredients", style: AppStyles.sectionTitle),
                      AppStyles.smallSeparator,
                      for (final ingredient in recipeDetail.ingredients)
                        Text(ingredient.toString()),
                      AppStyles.mediumSeparator,
                      Text("Preparació", style: AppStyles.sectionTitle),
                      AppStyles.smallSeparator,
                      for (var i = 0; i < recipeDetail.steps.length; i++)
                        Text("${i + 1}. ${recipeDetail.steps[i]}"),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void shareRecipe(RecipeDetail recipeDetail) {
    var text =
        "${recipeDetail.title}\n\n"
        "Ingredients:\n";
    for (final ingredient in recipeDetail.ingredients) {
      text += "· ${ingredient.toString()}\n";
    }
    text += "\nPreparació:\n";
    for (var i = 0; i < recipeDetail.steps.length; i++) {
      text += "${i + 1}. ${recipeDetail.steps[i]}\n";
    }
    SharePlus.instance.share(ShareParams(text: text));
  }

  void openVideos(RecipeDetail recipeDetail) {
    final url = Uri.https('www.youtube.com', '/results', {
      'search_query': 'recepta ${recipeDetail.title}',
    });
    launchUrl(url, mode: .externalApplication);
  }
}
