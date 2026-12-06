import 'package:flutter/material.dart';

// точка входа в приложение
void main() {
  runApp(const MyApp());
}

// корневой виджет, экран статичный поэтому обходимся без состояния
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // убираем красную плашку debug в углу экрана
      debugShowCheckedModeBanner: false,
      home: WebDevPage(),
    );
  }
}

// главный экран со справкой по веб разработке
class WebDevPage extends StatelessWidget {
  const WebDevPage({super.key});

  // палитра голубой и белый без всякого неона
  static const Color mainBlue = Color(0xFF2196F3);
  static const Color deepBlue = Color(0xFF1565C0);
  static const Color paleBlue = Color(0xFFE3F2FD);
  static const Color borderBlue = Color(0xFF90CAF9);
  static const Color textDark = Color(0xFF263238);
  static const Color textGray = Color(0xFF546E7A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // белый фон всего экрана
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'ВЕБ-РАЗРАБОТКА',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: mainBlue,
        elevation: 0, // без тени под шапкой
      ),
      // скролл если контент не влезает по высоте
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= название направления =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: paleBlue,
                border: Border.all(color: mainBlue, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Фронтенд-разработка',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: deepBlue,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 16), // отступ между блоками
            // ================= описание предметной области =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: paleBlue,
                border: Border.all(color: borderBlue, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Веб-разработка — это создание сайтов и веб-приложений, '
                'которые работают в браузере на любых устройствах. '
                'Клиентская часть строится на трёх основных технологиях: '
                'HTML отвечает за структуру страницы, CSS за оформление, '
                'а JavaScript за поведение и интерактив. Серверная часть '
                'принимает запросы, работает с базами данных и передаёт '
                'данные по протоколу HTTP. Сегодня во фронтенде активно '
                'применяются фреймворки React, Vue и Angular, а готовую '
                'вёрстку отлаживают прямо в инструментах разработчика браузера.',
                style: TextStyle(fontSize: 15, color: textDark, height: 1.5),
                textAlign: TextAlign.justify,
              ),
            ),
            const SizedBox(height: 16),
            // ================= картинка и сферы применения =================
            // ряд тянется по высоте до самого высокого блока
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // левая половина это картинка
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: mainBlue, width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.network(
                        'https://img.icons8.com/color/256/html-5.png',
                        // ограничиваем высоту чтобы логотип не раздувал ряд
                        height: 150,
                        fit: BoxFit.contain,
                        // если сети нет показываем иконку вместо картинки
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.laptop_mac,
                              size: 90, color: mainBlue);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12), // отступ между колонками
                  // правая половина это список применений
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: paleBlue,
                        border: Border.all(color: borderBlue, width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('1. Сайты и лендинги — визитки и промо-страницы',
                              style: TextStyle(fontSize: 14, color: textDark)),
                          SizedBox(height: 8),
                          Text('2. SPA — приложения без перезагрузки страницы',
                              style: TextStyle(fontSize: 14, color: textDark)),
                          SizedBox(height: 8),
                          Text('3. Интернет-магазины — каталог и оплата',
                              style: TextStyle(fontSize: 14, color: textDark)),
                          SizedBox(height: 8),
                          Text('4. Веб-сервисы и CRM — данные в браузере',
                              style: TextStyle(fontSize: 14, color: textDark)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // линия разделитель между блоками
            Divider(color: mainBlue, thickness: 1),
            const SizedBox(height: 16),
            // ================= кто делал =================
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: paleBlue,
                    border: Border.all(color: mainBlue, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.person, size: 32, color: deepBlue),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: paleBlue,
                      border: Border.all(color: borderBlue, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Бескоровайный И.А. ИКБО-66-23',
                      style: TextStyle(fontSize: 15, color: textDark),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
