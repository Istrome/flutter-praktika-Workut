import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../mock/exercises_data.dart';
import '../../../models/exercise.dart';

part 'home_event.dart';
part 'home_state.dart';

// Бизнес-логика главного экрана: принимает события, выдаёт состояния
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  // Начальное состояние при создании блока - ничего не загружено
  HomeBloc() : super(const HomeInitial()) {
    // Для события LoadExercisesEvent вызываем обработчик _onLoadExercises
    on<LoadExercisesEvent>(_onLoadExercises);
  }

  Future<void> _onLoadExercises(
    LoadExercisesEvent event,
    Emitter<HomeState> emit,
  ) async {
    // Показываем индикатор загрузки
    emit(const HomeLoading());
    try {
      // Имитация загрузки данных
      await Future.delayed(const Duration(milliseconds: 500));
      // Отдаём новое состояние со списком упражнений
      emit(HomeLoaded(exercisesData));
    } catch (e) {
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}
