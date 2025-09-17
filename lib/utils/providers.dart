import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/ingredient.dart';
import '../models/macros.dart';
import '../utils/json_loader.dart';

final ingredientsProvider = FutureProvider<List<Ingredient>>((ref) async {
  return loadIngredients();
});

class GramsController extends StateNotifier<Map<String, double>> {
  GramsController() : super(const {});
  void setGrams(String id, double grams) {
    final g = grams.isNaN || grams.isInfinite || grams < 0 ? 0.0 : grams;
    state = {
      ...state,
      id: g
    };
  }
}

final gramsProvider = StateNotifierProvider<GramsController, Map<String, double>>(
      (ref) => GramsController(),
);

final totalsProvider = Provider<Macros>((ref) {
  final grams = ref.watch(gramsProvider);
  final ingredients = ref.watch(ingredientsProvider);

  return ingredients.maybeWhen(
    data: (list) => list.fold(
      const Macros(0, 0, 0, 0),
          (sum, ing) => sum + ing.forGrams(grams[ing.id] ?? 0.0),
    ),
    orElse: () => const Macros(0, 0, 0, 0),
  );
});
