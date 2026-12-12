import 'package:flutter/material.dart';

import 'models/tech_item.dart';
import 'pages/detail_page.dart';
import 'pages/home_page.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';

// точка входа в приложение
void main() {
  runApp(const MyApp());
}

// корневой виджет: описывает маршруты всего приложения
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // убираем красную плашку debug в углу экрана
      debugShowCheckedModeBanner: false,
      title: 'Веб-разработка',
      // приложение открывается с заставки
      initialRoute: Routes.loading,
      // простые маршруты описываются в таблице routes
      routes: {
        Routes.loading: (_) => const LoadingPage(),
        Routes.login: (_) => const LoginPage(),
        Routes.register: (_) => const RegisterPage(),
        Routes.home: (_) => const HomePage(),
      },
      // экран детализации требует аргумент с пунктом списка,
      // поэтому он обрабатывается отдельно в onGenerateRoute
      onGenerateRoute: (settings) {
        if (settings.name == Routes.detail) {
          final TechItem item = settings.arguments as TechItem;
          return MaterialPageRoute(builder: (_) => DetailPage(item: item));
        }
        return null; // незнакомый маршрут - используем таблицу routes
      },
    );
  }
}
