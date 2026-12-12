import 'package:flutter/material.dart';

// типы полей, от него зависит проверка ввода и наличие глаза
enum InputFieldType { fullName, email, password, confirmPassword }

// универсальное поле формы: одно имя иконки и валидации на все случаи
class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String hintText;
  final IconData prefixIcon;
  final TextEditingController controller;
  // для подтверждения пароля сюда передаётся контроллер основного пароля
  final TextEditingController? matchController;
  final TextInputAction textInputAction;
  // свой обработчик клавиши «готово», по умолчанию фокус уходит дальше
  final void Function(String)? onSubmitted;

  const CustomTextFormField({
    super.key,
    required this.inputType,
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
  // пароль по умолчанию скрыт точками
  bool hidePassword = true;

  // одна функция проверки на все типы полей
  String? validate(String? value) {
    // пустое и неопределённое значение не пропускаем никуда
    if (value == null || value.trim().isEmpty) {
      return 'Поле не может быть пустым';
    }
    switch (widget.inputType) {
      case InputFieldType.fullName:
        // только буквы и пробелы, цифра или знак - уже ошибка
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s]+$');
        if (!reg.hasMatch(value)) {
          return 'Полное имя может содержать только буквы и пробелы';
        }
      case InputFieldType.email:
        // текст, затем @, затем домен, в домене обязана быть точка
        final reg = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');
        if (!reg.hasMatch(value)) {
          return 'Введите корректный email: текст, @, домен с точкой';
        }
      case InputFieldType.password:
        // от 6 символов, минимум одна буква, одна цифра и один символ +_-
        final reg =
            RegExp(r'^(?=.*[A-Za-zА-Яа-яЁё])(?=.*\d)(?=.*[+_-]).{6,}$');
        if (!reg.hasMatch(value)) {
          return 'Пароль от 6 символов: буквы, цифры и символы (+, _, -)';
        }
      case InputFieldType.confirmPassword:
        // значение должно совпасть с полем основного пароля
        if (value != widget.matchController?.text) {
          return 'Пароли не совпадают';
        }
    }
    // null значит, что поле прошло проверку
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.inputType == InputFieldType.password ||
        widget.inputType == InputFieldType.confirmPassword;

    return TextFormField(
      controller: widget.controller,
      obscureText: isPassword && hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      textInputAction: widget.textInputAction,
      // поле проверяется сразу после первого взаимодействия с ним
      autovalidateMode: AutovalidateMode.onUserInteraction,
      // клавиша «далее» на клавиатуре переносит фокус на следующее поле
      onFieldSubmitted: widget.onSubmitted ??
          (_) => FocusScope.of(context).nextFocus(),
      style: const TextStyle(fontSize: 15, color: Colors.black),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 14),
        prefixIcon: Icon(widget.prefixIcon, size: 22, color: Colors.black),
        // глаз справа только у паролей
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  hidePassword ? Icons.visibility_off : Icons.visibility,
                  size: 20,
                  color: const Color(0xFF8A8A8A),
                ),
                // открытие и закрытие пароля через setState
                onPressed: () => setState(() => hidePassword = !hidePassword),
              )
            : null,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        // рамка-пилюля: у всех состояний один цвет, отличается толщина
        border: outline(Colors.black, 1.5),
        enabledBorder: outline(Colors.black, 1.5),
        focusedBorder: outline(Colors.black, 2),
        errorBorder: outline(const Color(0xFFD32F2F), 1.5),
        focusedErrorBorder: outline(const Color(0xFFD32F2F), 2),
      ),
      validator: validate,
    );
  }

  // рамка поля, чтобы не повторять один и тот же код пять раз
  OutlineInputBorder outline(Color color, double width) {
    return OutlineInputBorder(
      borderSide: BorderSide(color: color, width: width),
      borderRadius: BorderRadius.circular(30),
    );
  }
}
