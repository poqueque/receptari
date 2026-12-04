import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:receptari/l10n/app_localizations.dart';
import 'package:receptari/providers/favorites_provider.dart';
import 'package:receptari/widgets/empty_state.dart';
import 'package:receptari/widgets/recipe_grid.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onClearFavorites});

  final Function() onClearFavorites;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final favorites = context.watch<FavoritesProvider>().favorites;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.favorites),
        actions: [
          if (favorites.isNotEmpty)
            IconButton(
              tooltip: l.clearFavorites,
              onPressed: onClearFavorites,
              icon: Icon(Icons.delete),
            ),
        ],
      ),
      body: favorites.isEmpty
          ? Center(
              child: EmptyState(
                message: l.noFavorites,
                icon: Icons.favorite_border,
              ),
            )
          : RecipeGrid(filteredRecipes: favorites.toList()),
    );
  }
}
