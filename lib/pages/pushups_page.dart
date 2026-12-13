import 'package:flutter/material.dart';
import '../mock/pushup_variants_data.dart';
import '../routes.dart';

// Экран выбора вида отжиманий
class PushupsPage extends StatelessWidget {
  const PushupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Виды отжиманий'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: pushupVariantsData.length,
        itemBuilder: (context, index) {
          final variant = pushupVariantsData[index];
          return Card(
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(variant.image,
                    width: 56, height: 56, fit: BoxFit.cover),
              ),
              title: Text(variant.title),
              subtitle: Text(variant.shortDescription),
              trailing: const Icon(Icons.chevron_right),
              // Выбранный вид открывается на обычном экране подробностей
              onTap: () => Navigator.pushNamed(context, Routes.detail,
                  arguments: variant),
            ),
          );
        },
      ),
    );
  }
}
