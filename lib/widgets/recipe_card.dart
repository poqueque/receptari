import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:receptari/l10n/app_localizations.dart';
import 'package:receptari/models/recipe.dart';
import 'package:receptari/providers/favorites_provider.dart';
import 'package:receptari/styles/app_styles.dart';
import 'package:receptari/widgets/icon_text.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe, required this.onTap});

  final Recipe recipe;
  final Function() onTap;

  void toggleFavorite(BuildContext context, Recipe recipe) {
    final l = AppLocalizations.of(context);
    final favoritesProvider = context.read<FavoritesProvider>();
    final favorites = favoritesProvider.favorites;
    if (favorites.contains(recipe)) {
      favoritesProvider.remove(recipe);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.favoriteRemoved(recipe.title)),
          persist: false,
          duration: Duration(seconds: 3),
          action: SnackBarAction(
            label: l.undo,
            onPressed: () {
              favoritesProvider.add(recipe);
            },
          ),
        ),
      );
    } else {
      favoritesProvider.add(recipe);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<FavoritesProvider>().favorites.contains(
      recipe,
    );
    final l = AppLocalizations.of(context);

    return Card(
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: Image.network(
                recipe.imageUrl,
                width: .infinity,
                fit: .cover,
              ),
            ),
            Column(
              crossAxisAlignment: .center,
              children: [
                Text(
                  recipe.title,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppStyles.cardTitle,
                ),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    IconText(
                      icon: Icons.timer_outlined,
                      text: '${recipe.minutes} min.',
                    ),
                    IconButton(
                      tooltip: isFavorite ? l.removeFavorite : l.addFavorite,
                      onPressed: () => toggleFavorite(context, recipe),
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
