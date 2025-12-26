import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/book.dart';
import '../providers/books_provider.dart';
import '../providers/categories_provider.dart';

class NewBook extends ConsumerStatefulWidget {
  const NewBook({super.key});

  @override
  ConsumerState<NewBook> createState() => _NewBookState();
}

class _NewBookState extends ConsumerState<NewBook> {
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _yearController = TextEditingController();
  String? _selectedGenreId;

  void _submit() {
    final year = int.tryParse(_yearController.text);
    if (_titleController.text.isEmpty ||
        _selectedGenreId == null ||
        year == null)
      return;

    ref
        .read(booksProvider.notifier)
        .addBook(
          Book(
            id: DateTime.now().toString(),
            title: _titleController.text,
            author: _authorController.text,
            year: year,
            genreId: _selectedGenreId!,
          ),
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final genres = ref.watch(categoriesProvider);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Book Title'),
          ),
          TextField(
            controller: _authorController,
            decoration: const InputDecoration(labelText: 'Author'),
          ),
          TextField(
            controller: _yearController,
            decoration: const InputDecoration(labelText: 'Year'),
            keyboardType: TextInputType.number,
          ),
          DropdownButton<String>(
            value: _selectedGenreId,
            hint: const Text('Select Genre'),
            items: genres
                .map(
                  (g) => DropdownMenuItem(
                    value: g.id,
                    child: Row(
                      children: [
                        Icon(g.icon, size: 18),
                        const SizedBox(width: 8),
                        Text(g.title),
                      ],
                    ),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _selectedGenreId = v),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _submit, child: const Text('Save Book')),
        ],
      ),
    );
  }
}
