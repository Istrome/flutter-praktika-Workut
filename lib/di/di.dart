import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

// Файл создаётся генератором (dart run build_runner build)
import 'di.config.dart';

// Глобальный DI-контейнер
final getIt = GetIt.instance;

// Регистрирует все классы, помеченные аннотациями @injectable / @lazySingleton
@InjectableInit()
void setupDI() => getIt.init();
