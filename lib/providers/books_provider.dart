import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/book.dart';

const _url =
    'https://books-dd308-default-rtdb.europe-west1.firebasedatabase.app/';

class BooksState {
  final List<Book> books;
  final bool isLoading;
  const BooksState({required this.books, this.isLoading = false});
}

class BooksNotifier extends StateNotifier<BooksState> {
  BooksNotifier() : super(const BooksState(books: []));

  Future<void> fetchBooks() async {
    state = BooksState(books: state.books, isLoading: true);
    final response = await http.get(Uri.parse('$_url.json'));
    if (response.body == 'null') {
      state = const BooksState(books: [], isLoading: false);
      return;
    }
    final Map<String, dynamic> data = json.decode(response.body);
    final List<Book> loaded = [];
    for (final entry in data.entries) {
      loaded.add(
        Book(
          id: entry.key,
          title: entry.value['title'],
          author: entry.value['author'],
          year: entry.value['year'],
          genreId: entry.value['genreId'],
        ),
      );
    }
    state = BooksState(books: loaded, isLoading: false);
  }

  Future<void> addBook(Book book) async {
    state = BooksState(books: state.books, isLoading: true);
    final response = await http.post(
      Uri.parse('$_url.json'),
      body: json.encode({
        'title': book.title,
        'author': book.author,
        'year': book.year,
        'genreId': book.genreId,
      }),
    );
    final id = json.decode(response.body)['name'];
    state = BooksState(
      books: [
        ...state.books,
        Book(
          id: id,
          title: book.title,
          author: book.author,
          year: book.year,
          genreId: book.genreId,
        ),
      ],
      isLoading: false,
    );
  }

  Future<void> removeBook(Book book) async {
    final original = state.books;
    state = BooksState(
      books: state.books.where((b) => b.id != book.id).toList(),
    );
    final response = await http.delete(Uri.parse('$_url/${book.id}.json'));
    if (response.statusCode >= 400) state = BooksState(books: original);
  }

  Future<void> insertBook(Book book) async {
    state = BooksState(books: state.books, isLoading: true);
    await http.put(
      Uri.parse('$_url/${book.id}.json'),
      body: json.encode({
        'title': book.title,
        'author': book.author,
        'year': book.year,
        'genreId': book.genreId,
      }),
    );
    state = BooksState(books: [...state.books, book], isLoading: false);
  }
}

final booksProvider = StateNotifierProvider<BooksNotifier, BooksState>(
  (ref) => BooksNotifier(),
);
