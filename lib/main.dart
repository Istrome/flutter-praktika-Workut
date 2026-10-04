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
            IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                  child:  const ExerciseImage(),//image - 5 pos
                ),
                const SizedBox(width: 16),
              Flexible(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('1. Подтягивание'),
                    Text('2. Пресс'),
                    Text('3. Планка'),
                    Text('4. Бег')
                  ],
                ),
              ))
            ],
            ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const[
                Icon(Icons.groups,color: Colors.blue),
                SizedBox(width: 8),
                Text('Егоров Егор Алексеевич ИКБО-66-23', style: TextStyle(fontSize: 18),)]
            )
          ],
        ),
      )
      );
  }
}
class ExerciseImage extends StatefulWidget{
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
  }