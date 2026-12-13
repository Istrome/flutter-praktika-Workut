// Модель данных: одно упражнение
class Exercise {
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String image;
  // true - у упражнения есть виды (например, отжимания), нужен экран выбора
  final bool hasVariants;

  const Exercise({
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.image,
    this.hasVariants = false,
  });
}
