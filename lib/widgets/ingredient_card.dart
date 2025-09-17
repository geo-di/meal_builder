import 'package:flutter/material.dart';
import '../models/ingredient.dart';

class IngredientCard extends StatefulWidget {
  final Ingredient ingredient;
  final double grams;
  final ValueChanged<double> onChanged;

  const IngredientCard({
    super.key,
    required this.ingredient,
    required this.grams,
    required this.onChanged,
  });

  @override
  State<IngredientCard> createState() => _IngredientCardState();
}

class _IngredientCardState extends State<IngredientCard> {
  late final TextEditingController controller;
  late final FocusNode focusNode;

  String numToString(double v) {
    return v == 0 ? '' : (v % 1 == 0 ? v.toStringAsFixed(0) : v.toString());
  }

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: numToString(widget.grams));
    focusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant IngredientCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!focusNode.hasFocus) {
      final desired = numToString(widget.grams);
      if (controller.text != desired) controller.text = desired;
    }
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(widget.ingredient.name)),
                SizedBox(
                  width: 90,
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'grams', isDense: true),
                    onChanged: (val) {
                      final grams = double.tryParse(val.replaceAll(',', '.')) ?? 0.0;
                      widget.onChanged(grams);
                    },
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              'per 100g: ${widget.ingredient.per100g.kcal} kcal, '
                  'Protein ${widget.ingredient.per100g.protein}, '
                  'Carbs ${widget.ingredient.per100g.carbs}, '
                  'Fat ${widget.ingredient.per100g.fat}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
