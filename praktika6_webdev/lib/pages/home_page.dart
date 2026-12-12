import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';

import '../models/tech_item.dart';
import '../routes.dart';
import 'profile_page.dart';

// главный экран: контент из практики 4, нижняя панель и адаптивная раскладка
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // фирменные цвета макета практики 6
  static const Color headerGreen = Color(0xFFA6F32A);
  static const Color softGreen = Color(0xFFC8FF71);

  // индекс активной вкладки нижней панели
  int selectedIndex = 0;

  // вкладки: главный контент и профиль
  static final List<Widget> tabs = [
    const HomeContent(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // заголовок шапки зависит от активной вкладки
    final String title = selectedIndex == 0 ? 'ВЕБ-РАЗРАБОТКА' : 'Профиль';
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            fontFamily: selectedIndex == 0 ? 'RussoOne' : null,
            fontSize: selectedIndex == 0 ? 18 : 20,
            fontWeight: selectedIndex == 0 ? null : FontWeight.bold,
            letterSpacing: selectedIndex == 0 ? 2 : 0,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: headerGreen,
        elevation: 0,
      ),
      // IndexedStack сохраняет состояние вкладок при переключении
      body: IndexedStack(index: selectedIndex, children: tabs),
      bottomNavigationBar: NavigationBar(
        backgroundColor: softGreen,
        indicatorColor: headerGreen,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        animationDuration: const Duration(milliseconds: 400),
        selectedIndex: selectedIndex,
        // выбор пункта панели просто меняет индекс вкладки
        onDestinationSelected: (index) => setState(() => selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}

// содержимое вкладки «Главная»: перенесено из main.dart практики 4,
// оформление приведено к макету практики 6 (зелёная тема, рамки-пилюли)
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  // палитра простая: два зелёных и белый
  static const Color darkGreen = Color(0xFF558B2F);

  // отступ по вертикали: больше на десктопе и веб-платформе
  // final, потому что defaultTargetPlatform известен только при запуске
  static final double platformPadding =
      (kIsWeb ||
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux)
      ? 50
      : 20;

  // пункты списка с подробными текстами для экрана детализации
  final List<TechItem> items = const [
    TechItem(
      'HTML5',
      'Разметка и структура страниц сайта',
      Icons.html,
      'assets/images/html5.png',
      'HTML5 - актуальная версия языка гипертекстовой разметки. Она задаёт '
          'структуру страницы: заголовки, абзацы, списки, таблицы и формы, '
          'добавляет семантические теги (header, nav, article, footer) и '
          'встроенную поддержку аудио и видео без сторонних плагинов.',
    ),
    TechItem(
      'CSS3',
      'Оформление, стили и адаптивный дизайн',
      Icons.palette,
      'assets/images/css3.png',
      'CSS3 - язык описания внешнего вида страниц. С его помощью задаются '
          'цвета, шрифты, отступы, тени и анимации; медиа-запросы позволяют '
          'подстраивать вёрстку под ширину экрана, что и делает интерфейс '
          'адаптивным.',
    ),
    TechItem(
      'JavaScript',
      'Поведение страницы и интерактив',
      Icons.code,
      'assets/images/javascript.png',
      'JavaScript - язык сценариев, выполняющийся прямо в браузере. Он '
          'реагирует на действия пользователя, проверяет формы без перезагрузки '
          'страницы, обменивается данными с сервером по HTTP и лежит в основе '
          'фреймворков React, Vue и Angular.',
    ),
    TechItem(
      'Flutter',
      'Кроссплатформенные интерфейсы',
      Icons.flutter_dash,
      'assets/images/flutter.png',
      'Flutter - фреймворк для кроссплатформенной разработки. Интерфейс '
          'описывается виджетами и рисуется собственным движком, поэтому '
          'приложения на Flutter работают на Android, iOS, вебе и десктопе '
          'из одного кода.',
    ),
    TechItem(
      'Git',
      'Контроль версий и командная работа',
      Icons.account_tree,
      'assets/images/git.png',
      'Git - система контроля версий. Она сохраняет историю изменений '
          'проекта, позволяет работать в команде через ветки и слияния; '
          'сервисы GitHub и GitLab построены поверх Git.',
    ),
  ];

  // переход на экран детализации выбранного пункта
  void openDetail(BuildContext context, TechItem item) {
    // аргументы передаются через настройки маршрута
    Navigator.pushNamed(context, Routes.detail, arguments: item);
  }

  @override
  Widget build(BuildContext context) {
    // ширина окна решает: карточки в 2 столбца или один список
    final double width = MediaQuery.sizeOf(context).width;
    final bool twoColumns = width > 600;

    return SingleChildScrollView(
      // вертикальный отступ тоже зависит от платформы
      padding: EdgeInsets.fromLTRB(16, platformPadding / 2, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= название направления =================
          const Center(
            child: Text(
              'Фронтенд-разработка',
              style: TextStyle(
                fontFamily: 'RussoOne',
                fontSize: 18,
                color: darkGreen,
                letterSpacing: 1.5,
              ),
            ),
          ),
          SizedBox(height: platformPadding), // отступ между блоками
          // ================= описание предметной области =================
          const Text(
            'Веб-разработка - это создание сайтов и веб-приложений, '
            'которые работают в браузере на любых устройствах. '
            'Клиентская часть строится на трёх основных технологиях: '
            'HTML отвечает за структуру страницы, CSS за оформление, '
            'а JavaScript за поведение и интерактив. Серверная часть '
            'принимает запросы, работает с базами данных и передаёт '
            'данные по протоколу HTTP. Сегодня во фронтенде активно '
            'применяются фреймворки React, Vue и Angular, а готовую '
            'вёрстку отлаживают прямо в инструментах разработчика браузера.',
            style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.5),
            textAlign: TextAlign.justify,
          ),
          SizedBox(height: platformPadding),
          // ================= подпись перед лентой изображений =================
          const Text(
            'Технологии направления:',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // ============ горизонтальная лента картинок с переходом ============
          SizedBox(
            // без ограничения высоты горизонтальный список падает
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              itemBuilder: (context, index) {
                final TechItem item = items[index];
                return Container(
                  width: twoColumns ? 280 : 240,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 1.5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: GestureDetector(
                      // тап по картинке ленты тоже открывает детализацию
                      onTap: () => openDetail(context, item),
                      child: Image.asset(item.image, fit: BoxFit.contain),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: platformPadding),
          // ================= подпись перед списком карточек =================
          const Text(
            'Что нужно фронтенд-разработчику:',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // ============ карточки пунктов: адаптивно ============
          // при ширине больше 600 - две колонки (GridView), иначе один список
          twoColumns
              ? buildCardsGrid(width)
              : buildCardsList(),
          SizedBox(height: platformPadding),
          // ================= кто делал =================
          Row(
            children: [
              Icon(Icons.person, size: 36, color: darkGreen),
              const SizedBox(width: 16),
              const Text(
                'Бескоровайный И.А. ИКБО-66-23',
                style: TextStyle(fontSize: 15, color: Colors.black87),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // карточки в 2 столбца для широкого экрана
  Widget buildCardsGrid(double width) {
    // ширина колонки без внешних отступов и зазора между колонками
    final double columnWidth = (width - 32 - 12) / 2;
    return GridView.builder(
      // размер сетки по содержимому, скроллит внешний экран
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 10,
        // соотношение подобрано так, чтобы карточка была высотой с ListTile
        childAspectRatio: columnWidth / 76,
      ),
      itemBuilder: (context, index) {
        return buildCard(context, items[index]);
      },
    );
  }

  // обычный вертикальный список для узкого экрана
  Widget buildCardsList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: buildCard(context, items[index]),
        );
      },
    );
  }

  // карточка пункта: рамка-пилюля из макета, тап открывает детализацию
  Widget buildCard(BuildContext context, TechItem item) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.black, width: 1.5),
        borderRadius: BorderRadius.circular(28),
      ),
      child: ListTile(
        // иконка перед текстом
        leading: Icon(item.icon, color: darkGreen),
        title: Text(
          item.title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          item.description,
          style: const TextStyle(fontSize: 13, color: Colors.black54),
        ),
        // тап по карточке открывает экран детализации
        onTap: () => openDetail(context, item),
      ),
    );
  }
}
