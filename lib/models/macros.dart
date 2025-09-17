class Macros {
  final double kcal, protein, carbs, fat;


  const Macros(this.kcal, this.protein, this.carbs, this.fat);


  Macros scale(double factor) =>
      Macros(kcal * factor, protein * factor, carbs * factor, fat * factor);


  Macros operator +(Macros other) =>
      Macros(kcal + other.kcal, protein + other.protein, carbs + other.carbs, fat + other.fat);
}