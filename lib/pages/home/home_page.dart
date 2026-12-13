import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../di/di.dart';
import '../../models/exercise.dart';
import '../../theme/theme_toggle_action.dart';
import '../open_exercise.dart';
import '../profile_page.dart';
import 'bloc/home_bloc.dart';

// Оболочка главного экрана: содержимое + нижняя панель NavigationBar
class HomePage extends StatefulWidget {
  final int initialIndex; // с какой вкладки открыть (0 - главная, 1 - профиль)

  const HomePage({super.key, this.initialIndex = 0});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    // BlocProvider создаёт HomeBloc и сразу отправляет ему событие загрузки
    return BlocProvider(
      // Блок берём из DI-контейнера, а не создаём вручную
      create: (context) => getIt<HomeBloc>()..add(const LoadExercisesEvent()),
      child: Scaffold(
        // IndexedStack хранит обе вкладки и показывает выбранную
        body: IndexedStack(
          index: _selectedIndex,
          children: const [
            HomeContent(),
            ProfilePage(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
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
      ),
    );
  }
}

// Содержимое вкладки "Главная" (экран из практики 4)
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Десктоп и веб - больше вертикальные отступы
    final bool isDesktop = kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
    final double gap = isDesktop ? 40 : 20;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Programma trenirovok',
          style: TextStyle(fontFamily: 'BebasNeue-Regular', fontSize: 40),
        ),
        centerTitle: true,
        // Кнопка смены темы
        actions: const [ThemeToggleAction()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(border: Border.all(color: Theme.of(context).colorScheme.onSurface)),
              child: const Text(
                'Тренировки',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: gap),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(border: Border.all(color: Theme.of(context).colorScheme.onSurface)),
              child: const Text(
                'Тренировки — это регулярные физические упражнения, которые '
                'развивают силу, выносливость и гибкость, укрепляют здоровье и '
                'помогают держать себя в форме. В приложении собраны основные '
                'виды упражнений: отжимания, подтягивания, пресс, планка и бег. '
                'Нажмите на картинку или на упражнение в списке, чтобы узнать '
                'подробности.',
                style: TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(height: gap),
            const ImageRow(),
            SizedBox(height: gap),
            const ExerciseList(),
            SizedBox(height: gap),
            const Divider(),
            SizedBox(height: gap),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.groups, color: Colors.blue),
                SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'Егоров Егор Алексеевич ИКБО-66-23',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ImageRow extends StatelessWidget {
  const ImageRow({super.key});

  @override
  Widget build(BuildContext context) {
    // Картинки берём из тех же данных, что и список (из HomeBloc)
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is! HomeLoaded) {
          return const SizedBox(height: 200);
        }
        final exercises = state.exercises;
        return SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: exercises.length,
            itemBuilder: (context, index) {
              final exercise = exercises[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                // GestureDetector делает картинку кликабельной
                child: GestureDetector(
                  onTap: () => openExercise(context, exercise),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      exercise.image,
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// Список упражнений: UI перестраивается в зависимости от состояния HomeBloc
class ExerciseList extends StatelessWidget {
  const ExerciseList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return switch (state) {
          HomeInitial() => const Center(child: Text('Данные ещё не загружены')),
          HomeLoading() => const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            ),
          HomeError(:final message) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    // повторная отправка события в блок
                    onPressed: () =>
                        context.read<HomeBloc>().add(const LoadExercisesEvent()),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            ),
          HomeLoaded(:final exercises) => _buildList(context, exercises),
        };
      },
    );
  }

  // Одна карточка пункта; по нажатию открывается экран детализации
  Widget _buildCard(BuildContext context, Exercise exercise) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.fitness_center),
        title: Text(exercise.title),
        subtitle: Text(exercise.shortDescription),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
        onTap: () {
          openExercise(context, exercise);
        },
      ),
    );
  }

  Widget _buildList(BuildContext context, List<Exercise> exercises) {
    if (exercises.isEmpty) {
      return const Center(child: Text('Список пуст'));
    }

    final width = MediaQuery.sizeOf(context).width;

    // Адаптивность: шире 600 - сетка в 2 столбца, иначе обычный список
    if (width > 600) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: exercises.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          mainAxisExtent: 80,
        ),
        itemBuilder: (context, index) => _buildCard(context, exercises[index]),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: exercises.length,
      itemBuilder: (context, index) => _buildCard(context, exercises[index]),
    );
  }
}
