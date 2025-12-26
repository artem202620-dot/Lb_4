import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/category.dart';

final categoriesProvider = Provider(
  (ref) => const [
    MovieCategory(
      id: 'c1',
      title: 'Sci-Fi',
      color: Colors.blue,
      icon: Icons.rocket_launch,
    ),
    MovieCategory(
      id: 'c2',
      title: 'Science',
      color: Colors.teal,
      icon: Icons.biotech,
    ),
    MovieCategory(
      id: 'c3',
      title: 'Classics',
      color: Colors.purple,
      icon: Icons.menu_book,
    ),
    MovieCategory(
      id: 'c4',
      title: 'Motivational',
      color: Colors.orange,
      icon: Icons.lightbulb,
    ),
  ],
);
