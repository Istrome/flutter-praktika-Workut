import 'package:flutter/material.dart';

enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String labelText;
  final String hintText;
  final Widget prefixIcon;
  final TextEditingController controller;
  final TextEditingController? matchController;
  final TextInputAction textInputAction;
  final VoidCallback? onSubmitted;

  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.matchController,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hidePassword = true; // скрыт ли пароль

  bool get _isPassword =>
      widget.inputType == InputFieldType.password ||
          widget.inputType == InputFieldType.confirmPassword;

  String? _validator(String? value) {
    // 1. Не пустое и не null
    if (value == null || value.trim().isEmpty) {
      return 'Поле не может быть пустым';
    }

    switch (widget.inputType) {
      case InputFieldType.name:
      // только буквы (рус/англ) и пробелы
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s]+$');
        if (!reg.hasMatch(value)) {
          return 'Имя должно содержать только буквы и пробелы';
        }
        return null;

      case InputFieldType.email:
      // текст до @, текст после @, точка в домене
        final reg = RegExp(r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9\-]+(\.[A-Za-z0-9\-]+)*\.[A-Za-z]{2,}$');
        if (!reg.hasMatch(value.trim())) {
          return 'Введите корректный email (example@mail.com)';
        }
        return null;

      case InputFieldType.password:
        if (value.length < 6) {
          return 'Пароль должен быть не менее 6 символов';
        }
        if (!RegExp(r'[A-Za-z]').hasMatch(value)) {
          return 'Пароль должен содержать буквы';
        }
        if (!RegExp(r'\d').hasMatch(value)) {
          return 'Пароль должен содержать цифры';
        }
        if (!RegExp(r'[+_\-]').hasMatch(value)) {
          return 'Пароль должен содержать символ (+, _, -)';
        }
        return null;

      case InputFieldType.confirmPassword:
        if (value != widget.matchController?.text) {
          return 'Пароли не совпадают';
        }
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _isPassword && _hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      textInputAction: widget.textInputAction,
      // Переход фокуса: на "next" - к следующему полю, на "done" - своё действие
      onFieldSubmitted: (_) {
        if (widget.textInputAction == TextInputAction.next) {
          FocusScope.of(context).nextFocus();
        } else {
          widget.onSubmitted?.call();
        }
      },
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: _isPassword
            ? IconButton(
          icon: Icon(
            _hidePassword ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() => _hidePassword = !_hidePassword);
          },
        )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.black, width: 1.5),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      validator: _validator,
    );
  }
}