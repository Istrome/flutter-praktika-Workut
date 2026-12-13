import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

// Файл, который сгенерирует build_runner
part 'exercise_database.g.dart';

/// Таблица упражнений
/// @DataClassName задаёт имя класса одной строки, чтобы не путать с моделью Exercise
@DataClassName('ExerciseRow')
class Exercises extends Table {
  // Первичный ключ с автоувеличением
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get shortDescription => text()();
  TextColumn get fullDescription => text()();
  // Путь к картинке (assets/images/...)
  TextColumn get image => text()();
  // Категория: 'main' - основной список, 'pushups' - виды отжиманий
  TextColumn get category => text().withDefault(const Constant('main'))();
  // Есть ли у упражнения виды
  BoolColumn get hasVariants => boolean().withDefault(const Constant(false))();
}

/// Drift-база. @lazySingleton: DI создаст её один раз при первом обращении
@lazySingleton
@DriftDatabase(tables: [Exercises])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'workout_drift'));

  // Версия схемы. При изменении таблиц её увеличивают и пишут миграцию
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        // Вызывается один раз, когда база создаётся впервые
        onCreate: (m) async {
          // Создаём все таблицы
          await m.createAll();

          // Первоначальное заполнение (раньше это был список в mock-файле)
          await batch((batch) {
            batch.insertAll(exercises, [
              ExercisesCompanion.insert(
                title: 'Отжимания',
                shortDescription: 'Развивают грудь, трицепсы и плечи',
                fullDescription:
                    'Отжимания — базовое упражнение с собственным весом. '
                    'Примите упор лёжа, сгибайте и разгибайте руки, держа тело '
                    'прямой линией. Работают грудные мышцы, трицепсы, передние '
                    'пучки дельт и мышцы корпуса.',
                image: 'assets/images/01_classic_pushups.png',
                hasVariants: const Value(true),
              ),
              ExercisesCompanion.insert(
                title: 'Подтягивание',
                shortDescription: 'Развивает мышцы спины и бицепсы',
                fullDescription:
                    'Подтягивание — базовое упражнение на турнике. Возьмитесь за '
                    'перекладину хватом чуть шире плеч и подтянитесь до уровня '
                    'подбородка, затем плавно опуститесь. Работают широчайшие '
                    'мышцы спины, бицепсы и предплечья.',
                image: 'assets/images/06_pullup.png',
              ),
              ExercisesCompanion.insert(
                title: 'Пресс',
                shortDescription: 'Укрепляет мышцы живота',
                fullDescription:
                    'Пресс — упражнения для мышц живота. Лёжа на спине согните '
                    'колени и поднимайте корпус к коленям, не отрывая поясницу '
                    'от пола. Укрепляет мышцы кора и улучшает осанку.',
                image: 'assets/images/07_abs.png',
              ),
              ExercisesCompanion.insert(
                title: 'Планка',
                shortDescription: 'Статическое упражнение на корпус',
                fullDescription:
                    'Планка — статическое упражнение. Встаньте в упор на '
                    'предплечья, тело держите прямой линией от головы до пят и '
                    'удерживайте положение. Укрепляет мышцы корпуса, спины и плеч.',
                image: 'assets/images/08_plank.png',
              ),
              ExercisesCompanion.insert(
                title: 'Бег',
                shortDescription: 'Развивает выносливость',
                fullDescription:
                    'Бег — простое кардиоупражнение. Бегайте в комфортном темпе, '
                    'следите за дыханием и мягкой постановкой стопы. Развивает '
                    'выносливость и укрепляет сердечно-сосудистую систему.',
                image: 'assets/images/09_run.png',
              ),
              ExercisesCompanion.insert(
                title: 'Классические отжимания',
                shortDescription: 'Базовый вариант, нагружает всю грудь',
                fullDescription:
                    'Классические отжимания — основа всех вариантов. Упор лёжа, ладони на ширине плеч, тело прямое. Опускайтесь до касания грудью почти пола и выжимайте себя вверх. Работают грудные мышцы, трицепсы и передние дельты.',
                image: 'assets/images/01_classic_pushups.png',
                category: const Value('pushups'),
              ),
              ExercisesCompanion.insert(
                title: 'Широкие отжимания',
                shortDescription: 'Больше нагрузки на грудные мышцы',
                fullDescription:
                    'Широкие отжимания — ладони ставятся шире плеч. Локти уходят в стороны, поэтому основная нагрузка смещается на внешнюю часть грудных мышц, а трицепс работает меньше.',
                image: 'assets/images/02_wide_pushups.png',
                category: const Value('pushups'),
              ),
              ExercisesCompanion.insert(
                title: 'Отжимания алмазом',
                shortDescription: 'Акцент на трицепсы',
                fullDescription:
                    'Отжимания алмазом — ладони сведены вместе под грудью, пальцы образуют ромб. Локти идут вдоль корпуса. Основную нагрузку получают трицепсы и внутренняя часть груди.',
                image: 'assets/images/03_diamond_pushups.png',
                category: const Value('pushups'),
              ),
              ExercisesCompanion.insert(
                title: 'Отжимания с наклоном',
                shortDescription: 'Облегчённый вариант, нагрузка на низ груди',
                fullDescription:
                    'Отжимания с наклоном — руки стоят на возвышении (скамья, ящик), ноги на полу. Вес на руках меньше, поэтому вариант подходит новичкам. Нагружается нижняя часть грудных мышц.',
                image: 'assets/images/04_incline_pushups.png',
                category: const Value('pushups'),
              ),
              ExercisesCompanion.insert(
                title: 'Отжимания с подъёмом ног',
                shortDescription: 'Усложнённый вариант, нагрузка на верх груди',
                fullDescription:
                    'Отжимания с подъёмом ног — ноги лежат на возвышении, руки на полу. Большая часть веса приходится на руки, поэтому нагружаются верх груди и плечи. Вариант сложнее классического.',
                image: 'assets/images/05_decline_pushups.png',
                category: const Value('pushups'),
              ),
            ]);
          });
        },
      );
}
