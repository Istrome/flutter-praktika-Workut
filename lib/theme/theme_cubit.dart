import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// Cubit хранит текущий режим темы (ThemeMode.light или ThemeMode.dark)
// @injectable: DI регистрирует его как factory
@injectable
class ThemeCubit extends Cubit<ThemeMode> {
  // Начальное состояние - светлая тема
  ThemeCubit() : super(ThemeMode.light);

  // Переключить тему: если была тёмная - станет светлой, и наоборот
  void toggleTheme() {
    emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }
}
