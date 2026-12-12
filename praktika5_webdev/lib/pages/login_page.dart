import 'package:flutter/material.dart';

import '../widgets/text_field.dart';
import 'profile_page.dart';
import 'register_page.dart';

// экран авторизации по макету: приветствие, email, пароль, кнопка
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // ключ формы нужен, чтобы разом запустить проверку всех полей
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    // контроллеры освобождаем, чтобы не течь памятью
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void submit() {
    // validate() вернёт true, если каждый validator вернул null
    if (formKey.currentState?.validate() ?? false) {
      // после успешной отправки клавиатура закрывается
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Данные успешно прошли проверку'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      // небольшая пауза, чтобы уведомление успели увидеть
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            // имя при авторизации не вводится, уводим только email
            builder: (_) => ProfilePage(email: emailController.text.trim()),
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
          'Авторизация',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          // на широком экране форма не растягивается на всю ширину
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // приветственный блок из макета
                  const Text(
                    'Добро пожаловать!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Войдите в свой аккаунт',
                    style: TextStyle(fontSize: 15),
                  ),
                  const Text(
                    'Или создайте новый',
                    style: TextStyle(fontSize: 15, color: Color(0xFF8A8A8A)),
                  ),
                  const SizedBox(height: 24),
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
                    // на последнем поле клавиша «готово» отправляет форму
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => submit(),
                  ),
                  // ссылка под полем пароля, выровнена вправо
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 4),
                      ),
                      child: const Text(
                        'Забыли пароль?',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8A8A8A),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // чёрная кнопка-пилюля как в макете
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
                      child: const Text('Войти'),
                    ),
                  ),
                  const SizedBox(height: 18),
                  // переключение на регистрацию
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterPage(),
                        ),
                      ),
                      child: const Text.rich(
                        TextSpan(
                          text: 'Нет аккаунта? ',
                          style: TextStyle(fontSize: 14),
                          children: [
                            TextSpan(
                              text: 'Зарегистрируйтесь',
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
