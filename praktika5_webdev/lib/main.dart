import 'package:flutter/material.dart';

// страницы с формами, добавленные в практике 5
import 'pages/login_page.dart';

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

// модель одного пункта вертикального списка
class TechItem {
  final String title; // название пункта
  final String description; // короткое описание
  final IconData icon; // иконка перед текстом

  const TechItem(this.title, this.description, this.icon);
}

// главный экран со справкой по веб-разработке
// состояние экрану не нужно, поэтому он StatelessWidget
class WebDevPage extends StatelessWidget {
  const WebDevPage({super.key});

  // палитра голубой и белый без всякого неона
  static const Color mainBlue = Color(0xFF2196F3);
  static const Color deepBlue = Color(0xFF1565C0);
  static const Color paleBlue = Color(0xFFE3F2FD);
  static const Color borderBlue = Color(0xFF90CAF9);
  static const Color textDark = Color(0xFF263238);

  // список изображений для горизонтальной ленты
  final List<String> images = const [
    'assets/images/html5.png',
    'assets/images/css3.png',
    'assets/images/javascript.png',
    'assets/images/flutter.png',
    'assets/images/git.png',
  ];

  // данные для вертикального списка карточек
  final List<TechItem> items = const [
    TechItem('HTML5', 'Разметка и структура страниц сайта', Icons.html),
    TechItem('CSS3', 'Оформление, стили и адаптивный дизайн', Icons.palette),
    TechItem('JavaScript', 'Поведение страницы и интерактив', Icons.code),
    TechItem('Flutter', 'Кроссплатформенные интерфейсы', Icons.flutter_dash),
    TechItem('Git', 'Контроль версий и командная работа', Icons.account_tree),
  ];

  // короткое уведомление SnackBar с названием выбранного пункта
  void showItemSnackBar(BuildContext context, TechItem item) {
    // прячем предыдущее уведомление, чтобы новое не ждало своей очереди
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        // название выбранного пункта подставляется в текст уведомления
        content: Text('Выбран пункт: ${item.title} - ${item.description}'),
        // уведомление показывается ограниченное время
        duration: const Duration(seconds: 3),
        // плавающее уведомление с отступами от краёв экрана
        behavior: SnackBarBehavior.floating,
        backgroundColor: deepBlue,
        action: SnackBarAction(
          label: 'ЗАКРЫТЬ',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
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
                'Веб-разработка - это создание сайтов и веб-приложений, '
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
            // ================= подпись перед лентой изображений =================
            const Text(
              'Технологии направления:',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: deepBlue,
              ),
            ),
            const SizedBox(height: 10),
            // ============ горизонтальный ListView со скруглёнными углами ============
            SizedBox(
              // горизонтальному списку нужен ограниченный размер по высоте
              height: 150,
              child: ListView.builder(
                // лента прокручивается по горизонтали
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 280,
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: mainBlue, width: 1.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      // скругляем углы самого изображения
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        images[index],
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            // ================= подпись перед списком карточек =================
            const Text(
              'Что нужно фронтенд-разработчику:',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: deepBlue,
              ),
            ),
            const SizedBox(height: 10),
            // ============ вертикальный ListView карточек со SnackBar ============
            ListView.builder(
              // размер списка по содержимому, скроллит внешний экран
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final TechItem item = items[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  color: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: borderBlue, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    // иконка перед текстом
                    leading: Icon(item.icon, color: deepBlue),
                    // название пункта
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    // короткое описание
                    subtitle: Text(
                      item.description,
                      style: const TextStyle(fontSize: 13, color: textDark),
                    ),
                    // иконка после текста
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: mainBlue,
                    ),
                    // по нажатию на карточке выводится SnackBar
                    onTap: () => showItemSnackBar(context, item),
                  ),
                );
              },
            ),
            const SizedBox(height: 6),
            // линия разделитель между блоками
            Divider(color: mainBlue, thickness: 1),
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
            const SizedBox(height: 20),
            // ================= переход к формам из практики 5 =================
            Center(
              child: SizedBox(
                width: 220,
                height: 52,
                child: ElevatedButton(
                  // кнопка ведёт на экран авторизации
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  ),
                  style: ElevatedButton.styleFrom(
                    // чёрная кнопка-пилюля в стиле макетов форм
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
            ),
          ],
        ),
      ),
    );
  }
}
