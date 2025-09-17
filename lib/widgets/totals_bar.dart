import 'package:flutter/material.dart';
import '../models/macros.dart';


class TotalsBar extends StatelessWidget {
  final Macros totals;
  const TotalsBar({super.key, required this.totals});


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(25),
      color: Colors.grey[200],
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('Kcal: ${totals.kcal.round()}'),
              Text('Protein: ${totals.protein.toStringAsFixed(1)}g'),
              Text('Carbs: ${totals.carbs.toStringAsFixed(1)}g'),
              Text('Fat: ${totals.fat.toStringAsFixed(1)}g'),
            ],
          ),
        ],
      ),
    );
  }
}