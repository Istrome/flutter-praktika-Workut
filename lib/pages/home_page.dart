import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'detail_page.dart';
import 'profile_page.dart';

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
    return Scaffold(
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
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(border: Border.all(color: Colors.black)),
              child: const Text(
                'Отжимание',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: gap),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(border: Border.all(color: Colors.black)),
              child: const Text(
                'Отжимания — это базовое физическое упражнение, при котором вы '
                'принимаете положение упора лёжа и поочерёдно сгибаете и разгибаете '
                'руки, опуская и поднимая тело за счёт работы грудных мышц, трицепсов '
                'и передних пучков дельтовидных мышц. Также в стабилизации участвуют '
                'мышцы корпуса и ног.',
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

  static const List<String> images = [
    'assets/images/01_classic_pushups.png',
    'assets/images/02_wide_pushups.png',
    'assets/images/03_diamond_pushups.png',
    'assets/images/04_incline_pushups.png',
    'assets/images/05_decline_pushups.png',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(images[index], width: 200, height: 200, fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}

class ExerciseList extends StatelessWidget {
  const ExerciseList({super.key});

  static const List<String> titles = ['Подтягивание', 'Пресс', 'Планка', 'Бег'];
  static const List<String> subtitles = [
    'Развивает мышцы спины и бицепсы',
    'Укрепляет мышцы живота',
    'Статическое упражнение на корпус',
    'Развивает выносливость',
  ];
  static const List<String> descriptions = [
    'Подтягивание — базовое упражнение на турнике. Возьмитесь за перекладину '
        'хватом чуть шире плеч и подтянитесь до уровня подбородка, затем плавно '
        'опуститесь. Работают широчайшие мышцы спины, бицепсы и предплечья.',
    'Пресс — упражнения для мышц живота. Лёжа на спине согните колени и '
        'поднимайте корпус к коленям, не отрывая поясницу от пола. '
        'Укрепляет мышцы кора и улучшает осанку.',
    'Планка — статическое упражнение. Встаньте в упор на предплечья, тело '
        'держите прямой линией от головы до пят и удерживайте положение. '
        'Укрепляет мышцы корпуса, спины и плеч.',
    'Бег — простое кардиоупражнение. Бегайте в комфортном темпе, следите за '
        'дыханием и мягкой постановкой стопы. Развивает выносливость и '
        'укрепляет сердечно-сосудистую систему.',
  ];
  // Картинки для экрана детализации (используем имеющиеся в assets)
  static const List<String> images = [
    'assets/images/07_abs.png',      // подтягивание
    'assets/images/06_pullup.png',   // пресс
    'assets/images/08_plank.png',
    'assets/images/09_run.png',
  ];

  // Одна карточка пункта; по нажатию открывается экран детализации
  Widget _buildCard(BuildContext context, int index) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.fitness_center, color: Colors.blue),
        title: Text(titles[index]),
        subtitle: Text(subtitles[index]),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                title: titles[index],
                description: descriptions[index],
                image: images[index],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    // Адаптивность: шире 600 - сетка в 2 столбца, иначе обычный список
    if (width > 600) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: titles.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          mainAxisExtent: 80,
        ),
        itemBuilder: (context, index) => _buildCard(context, index),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: titles.length,
      itemBuilder: (context, index) => _buildCard(context, index),
    );
  }
}
