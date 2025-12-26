import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/book.dart';
import '../providers/categories_provider.dart';

class BookItem extends ConsumerWidget {
  const BookItem({super.key, required this.book});
  final Book book;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = ref
        .watch(categoriesProvider)
        .firstWhere((c) => c.id == book.genreId);
    return ListTile(
      leading: Icon(category.icon, color: category.color),
      title: Text(book.title),
      subtitle: Text('${book.author} (${book.year})'),
    );
  }
}
