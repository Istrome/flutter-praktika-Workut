import 'package:flutter/material.dart';
// Чёрная кнопка в стиле макета (используется на всех трёх экранах)
class BlackButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const BlackButton({super.key, required this.text, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        shape: const StadiumBorder(),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}