import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:receptari/l10n/app_localizations.dart';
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
    final l = AppLocalizations.of(context);
    final isFavorite = context.watch<FavoritesProvider>().favorites.contains(
      widget.recipe,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Receptari"),
        actions: [
          IconButton(
            tooltip: isFavorite ? l.removeFavorite : l.addFavorite,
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
            return Center(child: Text(l.recipeLoadError));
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
                            text: l.duration(recipeDetail.minutes),
                          ),
                          IconText(
                            icon: Icons.people_outline,
                            text: l.servings(recipeDetail.servings),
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
                            label: Text(l.share),
                          ),
                          AppStyles.smallSeparator,
                          OutlinedButton.icon(
                            onPressed: () {
                              openVideos(recipeDetail);
                            },
                            icon: Icon(Icons.play_circle_outlined),
                            label: Text(l.videos),
                          ),
                        ],
                      ),
                      AppStyles.bigSeparator,
                      CookingTimer(
                        minutes: recipeDetail.minutes,
                        title: recipeDetail.title,
                      ),
                      AppStyles.mediumSeparator,
                      Text(l.ingredients, style: AppStyles.sectionTitle),
                      AppStyles.smallSeparator,
                      for (final ingredient in recipeDetail.ingredients)
                        Text(ingredient.toString()),
                      AppStyles.mediumSeparator,
                      Text(l.preparation, style: AppStyles.sectionTitle),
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
    final l = AppLocalizations.of(context);
    var text =
        "${recipeDetail.title}\n\n"
        "${l.ingredients}:\n";
    for (final ingredient in recipeDetail.ingredients) {
      text += "· ${ingredient.toString()}\n";
    }
    text += "\n${l.preparation}:\n";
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
