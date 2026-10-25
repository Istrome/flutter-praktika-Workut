import 'package:flutter/material.dart';
import '../widgets/text_field.dart';
import '../widgets/black_button.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  // Поля сразу заполнены данными профиля (как на макете)
  final _nameController = TextEditingController(text: 'Егоров Егор Алексеевич');
  final _emailController = TextEditingController(text: 'test123@mail.ru');
  final _passwordController = TextEditingController(text: 'Pass_123');
  final _confirmController = TextEditingController(text: 'Pass_123');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Данные профиля сохранены')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // стрелка "назад" добавляется автоматически, т.к. экран открыт через push
        title: const Text('Профиль', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Аватар со скруглёнными углами и значком камеры поверх
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        'assets/images/avatar.png',
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const Icon(Icons.photo_camera, size: 36, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  inputType: InputFieldType.name,
                  labelText: 'ФИО',
                  hintText: 'Введите ФИО',
                  prefixIcon: const Icon(Icons.person_outline),
                  controller: _nameController,
                ),
                const SizedBox(height: 16),
                CustomTextFormField(
                  inputType: InputFieldType.email,
                  labelText: 'Email',
                  hintText: 'example@mail.com',
                  prefixIcon: const Icon(Icons.email_outlined),
                  controller: _emailController,
                ),
                const SizedBox(height: 16),
                CustomTextFormField(
                  inputType: InputFieldType.password,
                  labelText: 'Пароль',
                  hintText: 'Буквы, цифры и символ (+ _ -)',
                  prefixIcon: const Icon(Icons.security),
                  controller: _passwordController,
                ),
                const SizedBox(height: 16),
                CustomTextFormField(
                  inputType: InputFieldType.confirmPassword,
                  labelText: 'Повторите пароль',
                  hintText: 'Повторите пароль',
                  prefixIcon: const Icon(Icons.security),
                  controller: _confirmController,
                  matchController: _passwordController,
                  textInputAction: TextInputAction.done,
                  onSubmitted: _save,
                ),
                const SizedBox(height: 30),
                BlackButton(text: 'Сохранить', onPressed: _save),
              ],
            ),
          ),
        ),
      ),
    );
  }
}