import 'package:flutter/material.dart';

import '../widgets/text_field.dart';

// экран профиля: данные пользователя и формы для их изменения
class ProfilePage extends StatefulWidget {
  // имя приходит только после регистрации, при входе его нет
  final String? name;
  final String email;

  const ProfilePage({super.key, this.name, required this.email});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final formKey = GlobalKey<FormState>();
  // поля профиля заполняются тем, что пришло с предыдущих экранов
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // стартовые значения берём из аргументов конструктора
    nameController.text = widget.name ?? '';
    emailController.text = widget.email;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void save() {
    // профиль проверяется теми же правилами, что и регистрация
    if (formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Изменения сохранены'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void logout() {
    // возвращаемся на главный экран, сбрасывая всю навигацию
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Профиль',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  // аватар с иконкой вместо фотографии
                  const CircleAvatar(
                    radius: 44,
                    backgroundColor: Color(0xFFEEEEEE),
                    child: Icon(Icons.person, size: 48, color: Colors.black54),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    // если имя неизвестно, показываем email
                    widget.name ?? widget.email,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.email,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF8A8A8A),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomTextFormField(
                    inputType: InputFieldType.fullName,
                    hintText: 'ФИО',
                    prefixIcon: Icons.person_outline,
                    controller: nameController,
                  ),
                  const SizedBox(height: 14),
                  CustomTextFormField(
                    inputType: InputFieldType.email,
                    hintText: 'Email',
                    prefixIcon: Icons.mail_outline,
                    controller: emailController,
                  ),
                  const SizedBox(height: 14),
                  CustomTextFormField(
                    inputType: InputFieldType.password,
                    hintText: 'Новый пароль',
                    prefixIcon: Icons.shield_outlined,
                    controller: passwordController,
                  ),
                  const SizedBox(height: 14),
                  CustomTextFormField(
                    inputType: InputFieldType.confirmPassword,
                    hintText: 'Повторите пароль',
                    prefixIcon: Icons.shield_outlined,
                    controller: confirmController,
                    matchController: passwordController,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => save(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: const Text('Сохранить'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // выход обводкой, без заливки
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton(
                      onPressed: logout,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: const BorderSide(color: Colors.black, width: 1.5),
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: const Text('Выйти'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
