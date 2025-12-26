import 'package:flutter/material.dart';

class MovieCategory {
  final String id;
  final String title;
  final IconData icon;
  final Color color;

  const MovieCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });
}
