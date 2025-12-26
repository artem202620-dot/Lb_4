import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/category.dart';
import '../providers/books_provider.dart';
import '../widgets/book_item.dart';
import '../widgets/new_book.dart';

class BooksScreen extends ConsumerStatefulWidget {
  const BooksScreen({super.key, this.filterCategory});
  final MovieCategory? filterCategory;

  @override
  ConsumerState<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends ConsumerState<BooksScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(booksProvider.notifier).fetchBooks());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(booksProvider);
    final displayedBooks = widget.filterCategory == null
        ? state.books
        : state.books
              .where((b) => b.genreId == widget.filterCategory!.id)
              .toList();

    return Scaffold(
      appBar: widget.filterCategory != null
          ? AppBar(title: Text(widget.filterCategory!.title))
          : null,
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          builder: (ctx) => const NewBook(),
        ),
        child: const Icon(Icons.add),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: displayedBooks.length,
              itemBuilder: (ctx, i) {
                final book = displayedBooks[i];
                return Dismissible(
                  key: ValueKey(book.id),
                  onDismissed: (_) {
                    final notifier = ref.read(booksProvider.notifier);
                    notifier.removeBook(book);
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Deleted ${book.title}'),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () => notifier.insertBook(book),
                        ),
                      ),
                    );
                  },
                  child: BookItem(book: book),
                );
              },
            ),
    );
  }
}
