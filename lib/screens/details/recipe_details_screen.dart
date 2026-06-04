import 'package:flutter/material.dart';
import '../../data/models/recipe_model.dart';
import '../../core/app_colors.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailsScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              recipe.image,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            recipe.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          const SizedBox(height: 10),
          Text(
            "${recipe.cuisine} • ${recipe.caloriesPerServing} Kcal",
            style: const TextStyle(color: AppColors.textLight),
          ),
          const SizedBox(height: 20),
          const Text(
            "Instructions",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          const SizedBox(height: 10),
          ...recipe.instructions.map<Widget>((i) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text("• $i", style: const TextStyle(fontSize: 16, color: AppColors.textDark)),
          )).toList(),
        ],
      ),
    );
  }
}