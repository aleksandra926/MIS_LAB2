class MealDetail {
  final String id;
  final String name;
  final String category;
  final String instructions;
  final String image;
  final String youtube;
  final Map<String, String> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.instructions,
    required this.image,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    Map<String, String> ingredients = {};

    for (int i = 1; i <= 20; i++) {
      final ing = json["strIngredient$i"];
      final meas = json["strMeasure$i"];
      if (ing != null && ing.toString().trim().isNotEmpty) {
        ingredients[ing] = meas ?? "";
      }
    }

    return MealDetail(
      id: json["idMeal"],
      name: json["strMeal"],
      category: json["strCategory"],
      instructions: json["strInstructions"],
      image: json["strMealThumb"],
      youtube: json["strYoutube"] ?? "",
      ingredients: ingredients,
    );
  }
}
