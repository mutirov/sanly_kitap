import 'package:sanly_kitap/features/read/domain/entities/mock_book.dart';
abstract class ReadState {}

class ReadInitial extends ReadState {}

class ReadLoading extends ReadState {}

class ReadLoaded extends ReadState {
  final List<Book> topBooks;
  final List<Book> recommendedBooks;
  final List<Book> newArrivals;
  final List<Book> mostRead;
  final List<Category> categories;
  final List<Author> authors;
  final List<Book> discountedBooks;

  ReadLoaded({
    required this.topBooks,
    required this.recommendedBooks,
    required this.newArrivals,
    required this.mostRead,
    required this.categories,
    required this.authors,
    required this.discountedBooks,
  });
}

class ReadError extends ReadState {
  final String message;

  ReadError({required this.message});
}
