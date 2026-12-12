import 'package:flutter/material.dart';

import '../models/tech_item.dart';

// экран детализации выбранного пункта основного экрана
class DetailPage extends StatelessWidget {
  final TechItem item;

  const DetailPage({super.key, required this.item});

  // фирменные цвета макета практики 6
  static const Color headerGreen = Color(0xFFA6F32A);
  static const Color darkGreen = Color(0xFF558B2F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // в шапке - название выбранного пункта
        title: Text(
          item.title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: headerGreen,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // картинка пункта в рамке, как на основном экране
            Center(
              child: Container(
                width: 320,
                height: 180,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black, width: 1.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Image.asset(item.image, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              item.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              item.description,
              style: const TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            // подробное описание пункта
            Text(
              item.detail,
              style: const TextStyle(fontSize: 14, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 28),
            // возврат на основной экран (стрелка шапки делает то же самое)
            Center(
              child: SizedBox(
                width: 220,
                height: 52,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Вернуться'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
