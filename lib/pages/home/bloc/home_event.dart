part of 'home_bloc.dart';

// Базовый класс событий главного экрана
@immutable
sealed class HomeEvent {
  const HomeEvent();
}

// Событие: загрузить список упражнений
final class LoadExercisesEvent extends HomeEvent {
  const LoadExercisesEvent();
}
