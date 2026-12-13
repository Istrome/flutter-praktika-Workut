import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/exercises_repository.dart';
import '../../../models/exercise.dart';

// События
sealed class PushupsEvent {
  const PushupsEvent();
}

final class LoadPushupsEvent extends PushupsEvent {
  const LoadPushupsEvent();
}

// Состояния
sealed class PushupsState {
  const PushupsState();
}

final class PushupsLoading extends PushupsState {
  const PushupsLoading();
}

final class PushupsLoaded extends PushupsState {
  final List<Exercise> variants;
  const PushupsLoaded(this.variants);
}

final class PushupsError extends PushupsState {
  final String message;
  const PushupsError(this.message);
}

// Блок экрана выбора вида отжиманий (регистрируется в DI как factory)
@injectable
class PushupsBloc extends Bloc<PushupsEvent, PushupsState> {
  final ExercisesRepository repository;

  PushupsBloc(this.repository) : super(const PushupsLoading()) {
    on<LoadPushupsEvent>((event, emit) async {
      emit(const PushupsLoading());
      try {
        final variants = await repository.fetchVariants('pushups');
        emit(PushupsLoaded(variants));
      } catch (e) {
        debugPrint('Ошибка загрузки видов отжиманий: $e');
        emit(const PushupsError('Не удалось загрузить данные'));
      }
    });
  }
}
