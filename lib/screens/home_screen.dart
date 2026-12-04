import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:receptari/l10n/app_localizations.dart';
import 'package:receptari/providers/favorites_provider.dart';
import 'package:receptari/screens/favorites_screen.dart';
import 'package:receptari/screens/my_recipes_screen.dart';
import 'package:receptari/screens/recipe_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  Future<void> confirmClearFavorites() async {
    final l = AppLocalizations.of(context);
    final favoritesProvider = context.read<FavoritesProvider>();
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(l.clearFavorites),
        content: Text(l.clearFavoritesQuestion),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text(l.clear),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      favoritesProvider.clear();
      setState(() {});
    }
    debugPrint("$confirmed");
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final screens = [
      RecipeListScreen(),
      FavoritesScreen(onClearFavorites: confirmClearFavorites),
      MyRecipesScreen(),
    ];
    return PopScope(
      canPop: selectedIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          selectedIndex = 0;
          setState(() {});
        }
      },
      child: Scaffold(
        body: IndexedStack(index: selectedIndex, children: screens),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (value) {
            selectedIndex = value;
            setState(() {});
          },
          destinations: [
            NavigationDestination(icon: Icon(Icons.restaurant), label: l.all),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              label: l.favorites,
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              label: l.mine,
            ),
          ],
        ),
      ),
    );
  }
}
