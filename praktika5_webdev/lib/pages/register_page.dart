import 'package:flutter/material.dart';

import '../widgets/text_field.dart';
import 'profile_page.dart';

// экран регистрации: четыре поля с валидацией и подтверждением пароля
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();
  // контроллеры полей, они же источник данных для профиля
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    // четыре контроллера освобождаем при закрытии экрана
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void submit() {
    // проверка запустит validator у всех четырёх полей
    if (formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Данные успешно прошли проверку'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            // имя и email увозим с собой на профиль
            builder: (_) => ProfilePage(
              name: nameController.text.trim(),
              email: emailController.text.trim(),
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Регистрация',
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Регистрация',
                    style:
                        TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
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
                    hintText: 'Пароль',
                    prefixIcon: Icons.shield_outlined,
                    controller: passwordController,
                  ),
                  const SizedBox(height: 14),
                  CustomTextFormField(
                    inputType: InputFieldType.confirmPassword,
                    hintText: 'Повторите пароль',
                    prefixIcon: Icons.shield_outlined,
                    controller: confirmController,
                    // сюда передаётся основной пароль для сравнения
                    matchController: passwordController,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => submit(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: const Text('Зарегистрироваться'),
                    ),
                  ),
                  const SizedBox(height: 18),
                  // возврат на экран авторизации
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text.rich(
                        TextSpan(
                          text: 'Уже есть аккаунт? ',
                          style: TextStyle(fontSize: 14),
                          children: [
                            TextSpan(
                              text: 'Войдите',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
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
