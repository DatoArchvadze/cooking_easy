class Recipe {
  final int id;
  final String name, image, cuisine;
  final int caloriesPerServing, prepTimeMinutes;
  final double rating;
  final List<String> instructions;

  Recipe({required this.id, required this.name, required this.image, required this.cuisine, required this.caloriesPerServing, required this.prepTimeMinutes, required this.rating, required this.instructions});

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      cuisine: json['cuisine'],
      caloriesPerServing: json['caloriesPerServing'],
      prepTimeMinutes: json['prepTimeMinutes'],
      rating: (json['rating'] as num).toDouble(),
      instructions: List<String>.from(json['instructions']),
    );
  }
}