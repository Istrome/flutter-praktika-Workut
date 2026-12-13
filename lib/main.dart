import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di/di.dart';
import 'routes.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home/home_page.dart';
import 'pages/detail_page.dart';
import 'pages/pushups_page.dart';

void main() {
  // Нужно, если до runApp выполняется код, использующий платформу
  WidgetsFlutterBinding.ensureInitialized();
  // Регистрируем зависимости до запуска приложения
  setupDI();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // ThemeCubit берём из DI-контейнера
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light, // светлая тема
            darkTheme: AppTheme.dark, // тёмная тема
            themeMode: themeMode, // сюда передаём состояние Cubit
            initialRoute: Routes.loading,
            routes: {
              Routes.loading: (context) => const LoadingPage(),
              Routes.login: (context) => const LoginPage(),
              Routes.register: (context) => const RegisterPage(),
              Routes.home: (context) => const HomePage(),
              Routes.detail: (context) => const DetailPage(),
              Routes.pushups: (context) => const PushupsPage(),
            },
          );
        },
      ),
    );
  }
}
