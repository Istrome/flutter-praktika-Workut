// Модель данных приложения: одно упражнение
// Это обычный класс Dart, он ничего не знает про базу данных
class Exercise {
  final int id;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String image;
  // true - у упражнения есть виды (отжимания), нужен экран выбора
  final bool hasVariants;

  const Exercise({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.image,
    this.hasVariants = false,
  });
}
