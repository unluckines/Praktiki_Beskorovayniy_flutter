import 'package:flutter/material.dart';

import '../routes.dart';
import '../widgets/text_field.dart';

// вкладка «Профиль» нижней панели: редактирование данных пользователя
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void save() {
    // данные профиля проверяются тем же виджетом поля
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
    // выход: на экран авторизации, очищая всю историю навигации
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            const Text(
              'Профиль',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // аватар с иконкой вместо фотографии
            const CircleAvatar(
              radius: 44,
              backgroundColor: Color(0xFFEEEEEE),
              child: Icon(Icons.person, size: 48, color: Colors.black54),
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
    );
  }
}
