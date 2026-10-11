import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}
// Общие настройки и стартовый экран
class MyApp extends StatelessWidget{
  const MyApp({super.key});

@override
Widget build (BuildContext context){
  return const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AboutPage(),
  );
  }
}
// Главный экран
class AboutPage extends StatelessWidget{
  const AboutPage ({super.key});
  @override
  Widget build (BuildContext context){
    return Scaffold(
      // Верхняя панель - заголовок
      appBar: AppBar(
        title: const Text('Programma trenirovok', style: TextStyle(fontFamily: 'BebasNeue-Regular', fontSize: 40),),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ), //AppBar
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Название упражнения
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(border: Border.all(color: Colors.black)),
              child: const Text('Отжимание',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),//Text
            ),
            const SizedBox(height: 20),
            //Описание
            Container(
              width: double.infinity,
                padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(border: Border.all(color: Colors.black)),
              child: const Text('Отжимания — это базовое физическое упражнение, при котором вы принимаете положение упора лёжа и поочерёдно сгибаете и разгибаете руки, опуская и поднимая тело за счёт работы грудных мышц, трицепсов и передних пучков дельтовидных мышц. Также в стабилизации участвуют мышцы корпуса и ног.',
                style: TextStyle(fontSize: 16),
              ),
            ),
              const SizedBox(height: 20),
            // Картинка + Список, каждый в своей рамке
            const ImageRow(),
            const SizedBox(height: 20),
            const ExerciseList(),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const[
                Icon(Icons.groups,color: Colors.blue),
                SizedBox(width: 8),
                Flexible(child: Text('Егоров Егор Алексеевич ИКБО-66-23', textAlign: TextAlign.center, style: TextStyle(fontSize: 16))),
              ]
            )
          ],
        ),
      )
      );
  }
}
// Старая панелька упражнений - с кнопкой
/*class ExerciseImage extends StatefulWidget{
  const ExerciseImage({super.key});
  @override
  State<ExerciseImage> createState() => _ExerciseImageState();
  }
class _ExerciseImageState extends State<ExerciseImage>{
  var imagePaths = [  'assets/images/01_classic_pushups.png',
    'assets/images/02_wide_pushups.png',
    'assets/images/03_diamond_pushups.png',
    'assets/images/04_incline_pushups.png',
    'assets/images/05_decline_pushups.png',];
  var currentIndex = 0;
  void toggImages() {
    setState(() {
      currentIndex = (currentIndex + 1) % imagePaths.length;
    });
  }
    @override
    Widget build(BuildContext context){
      return Column(
        children: [GestureDetector(onTap: toggImages,
            child: Image.asset(imagePaths[currentIndex],width: 250),),
          ElevatedButton(onPressed: toggImages, child: const Text('Следующее упражнение')),
      ]);
    }
  }*/
  class ImageRow extends StatelessWidget {
  const ImageRow ({super.key});
    static const List<String> images = [ 'assets/images/01_classic_pushups.png',
      'assets/images/02_wide_pushups.png',
      'assets/images/03_diamond_pushups.png',
      'assets/images/04_incline_pushups.png',
      'assets/images/05_decline_pushups.png',
    ];

    @override
    Widget build(BuildContext context) {
      return SizedBox(height: 200,
        child: ListView.builder(scrollDirection: Axis.horizontal,
          itemCount: images.length,
          itemBuilder: (context, index) {
            return Padding(padding: const EdgeInsets.only(right: 12),
              child: ClipRRect(borderRadius: BorderRadius.circular(16),
                child: Image.asset(images[index], width: 200,height: 200, fit: BoxFit.cover),
              ),
            );
          },
        ),
      );
    }
  }
  class ExerciseList extends StatelessWidget{
  const ExerciseList({super.key});
  static const List <String> titles = [
    "Подтягивание",
    "Пресс",
    "Планка",
    "Бег",
  ];
  static const List<String> subtitles = [
    'Развивает мышцы спины и бицепсы',
    'Укрепляет мышцы живота',
    'Статическое упражнение на корпус',
    'Развивает выносливость',
  ];
  @override
    Widget build (BuildContext context){
    return ListView.builder(shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: titles.length,
    itemBuilder: (context, index){
      return Card(
        child: ListTile(
          leading: const Icon (Icons.fitness_center, color: Colors.blue,),
          title: Text (titles[index]),
          subtitle: Text(subtitles[index]),
          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
          onTap: (){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(titles[index]), duration: const Duration(seconds: 2),
            ),
                );
          },
        ),
      );
    },
    );
  }
  }