import 'package:flutter/material.dart';

// точка входа в приложение
void main() {
  runApp(const MyApp());
}

// корневой виджет, состояние в нём не нужно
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

// главный экран со справкой по веб-разработке
// экран изменяет состояние, поэтому делаем его StatefulWidget
class WebDevPage extends StatefulWidget {
  const WebDevPage({super.key});

  @override
  State<WebDevPage> createState() => _WebDevPageState();
}

// класс состояния главного экрана
class _WebDevPageState extends State<WebDevPage> {
  // палитра голубой и белый без всякого неона
  static const Color mainBlue = Color(0xFF2196F3);
  static const Color deepBlue = Color(0xFF1565C0);
  static const Color paleBlue = Color(0xFFE3F2FD);
  static const Color borderBlue = Color(0xFF90CAF9);
  static const Color textDark = Color(0xFF263238);

  // список из 5 изображений по теме «Веб-разработка»
  final List<String> images = [
    'assets/images/html5.png',
    'assets/images/css3.png',
    'assets/images/javascript.png',
    'assets/images/flutter.png',
    'assets/images/git.png',
  ];

  // подписи к изображениям, показываются под картинкой
  final List<String> names = [
    'HTML5 — язык разметки страниц',
    'CSS3 — оформление и стили',
    'JavaScript — поведение и интерактив',
    'Flutter — кроссплатформенные приложения',
    'Git — контроль версий кода',
  ];

  // индекс текущей картинки, это и есть состояние экрана
  int current = 0;

  // метод циклической смены изображения через setState
  void nextImage() {
    setState(() {
      // остаток от деления возвращает индекс к нулю после последней картинки
      current = (current + 1) % images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // белый фон всего экрана
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'ВЕБ-РАЗРАБОТКА',
          style: TextStyle(
            // кастомный шрифт заголовка из assets/fonts
            fontFamily: 'RussoOne',
            fontSize: 20,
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
                  fontFamily: 'RussoOne',
                  fontSize: 18,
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
                  // левая половина это картинка с переключением
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: mainBlue, width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // нажатие на изображении тоже меняет картинку
                          GestureDetector(
                            onTap: nextImage,
                            child: Image.asset(
                              images[current],
                              // ограничиваем высоту чтобы картинка не раздувала ряд
                              height: 120,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // подпись текущей технологии меняется вместе с картинкой
                          Text(
                            names[current],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 13, color: textDark),
                          ),
                          const SizedBox(height: 8),
                          // кнопка циклической смены изображения
                          ElevatedButton(
                            onPressed: nextImage,
                            child: const Text('Следующая технология'),
                          ),
                        ],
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
