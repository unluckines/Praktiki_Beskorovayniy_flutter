import 'package:flutter/material.dart';

import '../routes.dart';

// экран заставки: имитация загрузки и переход к авторизации через 4 секунды
class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  // фирменные цвета макета практики 6
  static const Color headerGreen = Color(0xFFA6F32A);
  static const Color softGreen = Color(0xFFC8FF71);
  static const Color darkGreen = Color(0xFF558B2F);

  @override
  void initState() {
    super.initState();
    // имитация инициализации (загрузка настроек, данных)
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      // переход с заменой: назад на заставку вернуться нельзя
      Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'НАЗВАНИЕ ПРИЛОЖЕНИЯ',
          style: TextStyle(fontFamily: 'RussoOne', fontSize: 16, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: headerGreen,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // логотип приложения в круге
            CircleAvatar(
              radius: 56,
              backgroundColor: softGreen,
              child: Icon(Icons.flutter_dash, size: 64, color: darkGreen),
            ),
            const SizedBox(height: 20),
            const Text(
              'НАЗВАНИЕ ПРИЛОЖЕНИЯ',
              style: TextStyle(
                fontFamily: 'RussoOne',
                fontSize: 18,
                letterSpacing: 2,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 28),
            // индикатор пока идут «подготовительные» работы
            const CircularProgressIndicator(color: darkGreen),
          ],
        ),
      ),
    );
  }
}
