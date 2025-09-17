import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/ingredient.dart';


Future<List<Ingredient>> loadIngredients() async {
  final raw = await rootBundle.loadString('assets/intern-case-1.json');
  final data = json.decode(raw) as Map<String, dynamic>;
  final list = data['ingredients'] as List;
  return list.map((e) => Ingredient.fromMap(e)).toList();
}