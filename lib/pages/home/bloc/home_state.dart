part of 'home_bloc.dart';

// Базовый класс состояний главного экрана
@immutable
sealed class HomeState {
  const HomeState();
}

// Ничего не загружено
final class HomeInitial extends HomeState {
  const HomeInitial();
}

// Идёт загрузка
final class HomeLoading extends HomeState {
  const HomeLoading();
}

// Успешная загрузка: получен список упражнений
final class HomeLoaded extends HomeState {
  final List<Exercise> exercises;
  const HomeLoaded(this.exercises);
}

// Ошибка при загрузке
final class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}
