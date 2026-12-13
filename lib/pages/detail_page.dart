import 'package:flutter/material.dart';
import '../models/exercise.dart';
import '../theme/theme_toggle_action.dart';
import 'home/home_page.dart';

// Экран детализации пункта (упражнения)
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Получаем упражнение, переданное через arguments
    final exercise = ModalRoute.of(context)!.settings.arguments as Exercise;

    return Scaffold(
      // Стрелка "назад" появится сама, т.к. экран открыт через push
      appBar: AppBar(
        title: Text(exercise.title),
        centerTitle: true,
        actions: const [ThemeToggleAction()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  exercise.image,
                  width: 280,
                  height: 280,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(exercise.fullDescription, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index == 0) {
            Navigator.pop(context); // назад на главный экран
          } else {
            // открыть главный экран сразу на вкладке "Профиль"
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const HomePage(initialIndex: 1)),
              (route) => false,
            );
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}
