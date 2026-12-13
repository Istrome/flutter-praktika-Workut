// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:prac2/data/exercise_database.dart' as _i680;
import 'package:prac2/data/exercises_repository.dart' as _i868;
import 'package:prac2/pages/home/bloc/home_bloc.dart' as _i938;
import 'package:prac2/pages/pushups/bloc/pushups_bloc.dart' as _i417;
import 'package:prac2/theme/theme_cubit.dart' as _i239;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i239.ThemeCubit>(() => _i239.ThemeCubit());
    gh.lazySingleton<_i680.AppDatabase>(() => _i680.AppDatabase());
    gh.lazySingleton<_i868.ExercisesRepository>(
      () => _i868.ExercisesRepository(gh<_i680.AppDatabase>()),
    );
    gh.factory<_i938.HomeBloc>(
      () => _i938.HomeBloc(gh<_i868.ExercisesRepository>()),
    );
    gh.factory<_i417.PushupsBloc>(
      () => _i417.PushupsBloc(gh<_i868.ExercisesRepository>()),
    );
    return this;
  }
}
