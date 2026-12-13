import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/exercise.dart';
// as db: чтобы не путать классы Drift с классами приложения
import 'exercise_database.dart' as db;

/// Репозиторий: посредник между BLoC и базой данных.
/// BLoC работает только с моделью Exercise и не знает про Drift
@lazySingleton
class ExercisesRepository {
  final db.AppDatabase _db;

  // База приходит снаружи (из DI), репозиторий сам её не создаёт
  ExercisesRepository(this._db);

  // Преобразование строки таблицы в модель приложения
  Exercise _toModel(db.ExerciseRow row) => Exercise(
        id: row.id,
        title: row.title,
        shortDescription: row.shortDescription,
        fullDescription: row.fullDescription,
        image: row.image,
        hasVariants: row.hasVariants,
      );

  // READ: получить все упражнения
  Future<List<Exercise>> fetchExercises() async {
    // Только основной список (категория main)
    final rows = await (_db.select(_db.exercises)
          ..where((t) => t.category.equals('main')))
        .get();
    return rows.map(_toModel).toList();
  }

  // READ: виды упражнения (например, виды отжиманий)
  Future<List<Exercise>> fetchVariants(String category) async {
    final rows = await (_db.select(_db.exercises)
          ..where((t) => t.category.equals(category)))
        .get();
    return rows.map(_toModel).toList();
  }

  // READ: получить одно упражнение по id
  Future<Exercise> fetchExercise(int id) async {
    final row = await (_db.select(_db.exercises)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    return _toModel(row);
  }

  // CREATE: добавить упражнение, возвращает id новой записи
  Future<int> addExercise({
    required String title,
    required String shortDescription,
    required String fullDescription,
    required String image,
  }) {
    return _db.into(_db.exercises).insert(
          db.ExercisesCompanion.insert(
            title: title,
            shortDescription: shortDescription,
            fullDescription: fullDescription,
            image: image,
          ),
        );
  }

  // UPDATE: изменить название упражнения
  Future<void> updateTitle(int id, String title) async {
    await (_db.update(_db.exercises)..where((t) => t.id.equals(id))).write(
      db.ExercisesCompanion(title: Value(title)),
    );
  }

  // DELETE: удалить упражнение
  Future<void> deleteExercise(int id) async {
    await (_db.delete(_db.exercises)..where((t) => t.id.equals(id))).go();
  }
}
