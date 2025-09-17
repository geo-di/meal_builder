import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'ui/meal_screen.dart';


void main() => runApp(ProviderScope(child: MealApp()));


class MealApp extends StatelessWidget {
  const MealApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal Builder',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const MealScreen(),

    );
  }
}