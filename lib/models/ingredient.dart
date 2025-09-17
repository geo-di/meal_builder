import 'macros.dart';


class Ingredient {
  final String id;
  final String name;
  final Macros per100g;


  Ingredient(this.id, this.name, this.per100g);


  factory Ingredient.fromMap(Map<String, dynamic> m) => Ingredient(
    m['id'],
    m['name'],
    Macros(
      (m['per100g']['kcal'] as num).toDouble(),
      (m['per100g']['protein'] as num).toDouble(),
      (m['per100g']['carbs'] as num).toDouble(),
      (m['per100g']['fat'] as num).toDouble(),
    ),
  );


  Macros forGrams(double grams) => per100g.scale(grams / 100);
}