import 'package:sanly_kitap/features/store/domain/entities/book.dart';
import 'package:sanly_kitap/features/store/domain/repositories/book_repository.dart';

class BookUseCases {
  final BookRepository repository;

  BookUseCases(this.repository);

  Future<List<Book>> getBooks() => repository.getBooks();

  Future<Book> getBookDetails(String id) => repository.getBookDetails(id);

  Future<List<Book>> searchBooks(String query) => repository.searchBooks(query);

  Future<List<Book>> filterBooksByCategory(String categoryId) =>
      repository.filterBooksByCategory(categoryId);

  Future<List<Book>> filterBooksByLanguage(String languageCode) =>
      repository.filterBooksByLanguage(languageCode);

  Future<List<Book>> getDiscountedBooks() => repository.getDiscountedBooks();
}
