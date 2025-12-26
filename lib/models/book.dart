class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    required this.genreId,
  });

  final String id;
  final String title;
  final String author;
  final int year;
  final String genreId;

  Book copyWith({String? title, String? author, int? year, String? genreId}) {
    return Book(
      id: id,
      title: title ?? this.title,
      author: author ?? this.author,
      year: year ?? this.year,
      genreId: genreId ?? this.genreId,
    );
  }
}
