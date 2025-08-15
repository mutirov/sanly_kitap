import 'package:sanly_kitap/features/read/domain/entities/mock_book.dart';

abstract class StoreRepository {
  Future<List<Book>> getTopBooks();
  Future<List<Book>> getRecommendedBooks();
  Future<List<Book>> getNewArrivals();
  Future<List<Book>> getMostRead();
  Future<List<Author>> getAuthors();
  Future<List<Book>> getDiscountedBooks();
  Future<List<Category>> getCategories();
}
