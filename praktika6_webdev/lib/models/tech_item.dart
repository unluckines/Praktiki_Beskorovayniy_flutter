import 'package:flutter/material.dart';

// модель пункта основного экрана: карточка, лента и детализация
class TechItem {
  final String title; // название пункта
  final String description; // короткое описание для карточки
  final IconData icon; // иконка карточки
  final String image; // путь к картинке из assets
  final String detail; // подробный текст для экрана детализации

  const TechItem(this.title, this.description, this.icon, this.image, this.detail);
}
