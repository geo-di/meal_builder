import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/providers.dart';
import '../widgets/ingredient_card.dart';
import '../widgets/totals_bar.dart';

class MealScreen extends ConsumerWidget {
  const MealScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ingredients = ref.watch(ingredientsProvider);
    final gramsMap = ref.watch(gramsProvider);
    final totals = ref.watch(totalsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Build your meal')),
      body: SafeArea(
        child: ingredients.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(child: Text('Error: $e')),
          data: (ingredients) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: ingredients.length,
                    itemBuilder: (context, item) {
                      final ingredient = ingredients[item];
                      final grams = gramsMap[ingredient.id] ?? 0.0;
                      return IngredientCard(
                        ingredient: ingredient,
                        grams: grams,
                        onChanged: (newValue) {
                          ref.read(gramsProvider.notifier).setGrams(ingredient.id, newValue);
                        },
                      );
                    },
                  ),
                ),
                TotalsBar(totals: totals),
              ],
            );
          },
        ),
      ),
    );
  }
}
