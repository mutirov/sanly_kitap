import 'package:sanly_kitap/features/store/domain/entities/book.dart';

abstract class BookRepository {
  Future<List<Book>> getBooks();
  Future<Book> getBookDetails(String id);
  Future<List<Book>> searchBooks(String query);
  Future<List<Book>> filterBooksByCategory(String categoryId);
  Future<List<Book>> filterBooksByLanguage(String languageCode);
  Future<List<Book>> getDiscountedBooks();
}
