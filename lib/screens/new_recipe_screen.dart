import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:receptari/models/category.dart';
import 'package:receptari/models/ingredient.dart';
import 'package:receptari/models/recipe_detail.dart';
import 'package:receptari/repositories/firebase_recipe_repository.dart';
import 'package:receptari/repositories/recipe_repository.dart';
import 'package:receptari/styles/app_styles.dart';

class NewRecipeScreen extends StatefulWidget {
  const NewRecipeScreen({super.key});

  @override
  State<NewRecipeScreen> createState() => _NewRecipeScreenState();
}

class _NewRecipeScreenState extends State<NewRecipeScreen> {
  final formkey = GlobalKey<FormState>();
  String title = "";
  String description = "";
  int minutes = 0;
  int servings = 0;
  final RecipeRepository recipeRepository = FirebaseRecipeRepository();
  late Future<List<Category>> categoriesFuture;
  String categoryId = "";
  Category? selectedCategory;
  List<String> ingredients = [];
  List<String> steps = [];
  bool isSaving = false;
  bool modified = false;
  XFile? photo;

  @override
  void initState() {
    super.initState();
    categoriesFuture = recipeRepository.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !modified,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          confirmDiscard();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text("Nova recepta")),
        body: SingleChildScrollView(
          child: Form(
            key: formkey,
            autovalidateMode: .onUserInteractionIfError,
            onChanged: () {
              modified = true;
              setState(() {});
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: pickPhoto,
                    icon: Icon(Icons.camera),
                    label: Text("Escollir una foto"),
                  ),
                  if (photo != null)
                    Image.file(File(photo!.path), height: 200, fit: .cover),
                  TextFormField(
                    decoration: InputDecoration(labelText: "Títol"),
                    textCapitalization: .sentences,
                    textInputAction: .next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Has d'introduïr un títol";
                      }
                      if (value.length < 4) {
                        return "Com a mínim ha de tenir 3 caracters";
                      }
                      return null;
                    },
                    onSaved: (newValue) {
                      title = (newValue ?? "").trim();
                    },
                  ),
                  FutureBuilder(
                    future: categoriesFuture,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Text("No s'han pogut carregar les categories");
                      }
                      if (!snapshot.hasData) {
                        return LinearProgressIndicator();
                      }
                      final categories = snapshot.data!;
                      return DropdownButtonFormField<Category>(
                        items: [
                          for (final category in categories)
                            DropdownMenuItem(
                              value: category,
                              child: Text(category.name),
                            ),
                        ],
                        onChanged: (value) {
                          selectedCategory = value;
                        },
                        validator: (value) {
                          if (value == null) {
                            return "Has de seleccionar una categoria";
                          }
                          return null;
                        },
                      );
                    },
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: "Descripció"),
                    keyboardType: .multiline,
                    maxLines: null,
                    onSaved: (newValue) {
                      description = newValue!.trim();
                    },
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(labelText: "Minuts"),
                          keyboardType: .number,
                          textInputAction: .next,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            final int? number = int.tryParse(value ?? '');
                            if (number == null) {
                              return "Has d'introduïr un número";
                            }
                            if (number < 1 || number > 600) {
                              return "Entre 1 i 600";
                            }
                            return null;
                          },
                          onSaved: (newValue) {
                            final int? number = int.tryParse(newValue ?? '');
                            minutes = number ?? 0;
                          },
                        ),
                      ),
                      AppStyles.mediumSeparator,
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(labelText: "Racions"),
                          keyboardType: .number,
                          textInputAction: .next,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            final int? number = int.tryParse(value ?? '');
                            if (number == null) {
                              return "Has d'introduïr un número";
                            }
                            if (number < 1 || number > 20) {
                              return "Entre 1 i 20";
                            }
                            return null;
                          },
                          onSaved: (newValue) {
                            final int? number = int.tryParse(newValue ?? '');
                            servings = number ?? 0;
                          },
                        ),
                      ),
                    ],
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "Ingredients",
                      helperText: "Un ingredient per línia",
                    ),
                    keyboardType: .multiline,
                    maxLines: null,
                    validator: (value) {
                      if (toLines(value ?? '').isEmpty) {
                        return "Has d'introduïr al menys un ingredient";
                      }
                      return null;
                    },
                    onSaved: (newValue) {
                      ingredients = toLines(newValue ?? "");
                    },
                  ),

                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "Preparació",
                      helperText: "Un pas a cada línia",
                    ),
                    keyboardType: .multiline,
                    textCapitalization: .sentences,
                    maxLines: null,
                    validator: (value) {
                      if (toLines(value ?? '').isEmpty) {
                        return "Has d'introduïr al menys un pas";
                      }
                      return null;
                    },
                    onSaved: (newValue) {
                      steps = toLines(newValue ?? "");
                    },
                  ),
                  AppStyles.bigSeparator,
                  ElevatedButton(
                    onPressed: isSaving ? null : save,
                    child: isSaving
                        ? CircularProgressIndicator()
                        : Text("Guardar"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> save() async {
    isSaving = true;
    if (formkey.currentState!.validate()) {
      formkey.currentState!.save();
      debugPrint(
        "$title - $description - $minutes - $servings "
        "- $ingredients - $steps",
      );
      try {
        final id = Random().nextInt(0xFFFFFFFF);
        var imageUrl = selectedCategory?.imageUrl ?? "";
        if (photo != null) {
          imageUrl = await recipeRepository.uploadPhoto(photo!.path, id);
        }

        final RecipeDetail recipeDetail = RecipeDetail(
          id: id,
          title: title,
          description: description,
          imageUrl: imageUrl,
          category: selectedCategory?.name ?? "",
          minutes: minutes,
          servings: servings,
          ingredients: [
            for (final ingredient in ingredients)
              Ingredient(quantity: null, unit: null, name: ingredient),
          ],
          steps: steps,
        );

        await recipeRepository.addRecipe(
          recipeDetail,
          selectedCategory?.id ?? "",
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Recepta guardada")));
        Navigator.pop(context, true);
      } catch (e) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error guardant la recepta")));
      }
    }
    isSaving = false;
  }

  List<String> toLines(String text) {
    return text
        .split("\n")
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  Future<void> confirmDiscard() async {
    final discard = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Descartar"),
        content: Text("Segur que vols descartar la recepta?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: Text("Continuar"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text("Descartar"),
          ),
        ],
      ),
    );
    if (discard == true) {
      if (!mounted) return;
      Navigator.pop(context);
    }
  }

  Future<void> pickPhoto() async {
    final XFile? pickedPhoto = await ImagePicker().pickImage(
      source: .gallery,
      maxWidth: 1200,
      imageQuality: 80,
    );
    if (pickedPhoto == null) return;
    photo = pickedPhoto;
    setState(() {});
  }
}
