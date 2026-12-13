import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/exercises_repository.dart';
import '../../../models/exercise.dart';

part 'home_event.dart';
part 'home_state.dart';

// @injectable: DI регистрирует блок как factory (новый экземпляр на каждый запрос)
@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  // Репозиторий приходит через конструктор, его подставляет DI
  final ExercisesRepository repository;

  HomeBloc(this.repository) : super(const HomeInitial()) {
    on<LoadExercisesEvent>(_onLoadExercises);
  }

  Future<void> _onLoadExercises(
    LoadExercisesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      // Данные берём из базы через репозиторий
      final exercises = await repository.fetchExercises();
      emit(HomeLoaded(exercises));
    } catch (e) {
      debugPrint('Ошибка загрузки упражнений: $e');
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}
