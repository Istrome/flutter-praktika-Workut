import 'package:flutter/material.dart';
import '../models/exercise.dart';
import '../routes.dart';

// Открывает нужный экран: если у упражнения есть виды - экран выбора вида,
// иначе сразу экран подробностей
void openExercise(BuildContext context, Exercise exercise) {
  final route = exercise.hasVariants ? Routes.pushups : Routes.detail;
  Navigator.pushNamed(context, route, arguments: exercise);
}
