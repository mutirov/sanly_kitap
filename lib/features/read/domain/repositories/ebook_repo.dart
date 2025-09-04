import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';

abstract class EBookRepo {
  Future<List<EBook>> getTopBooks();
  Future<List<EBook>> getRecommendedBooks();
  Future<List<EBook>> getNewArrivals();
  Future<List<EBook>> getMostRead();
  Future<List<EAuthor>> getAuthors();
  Future<List<EBook>> getDiscountedBooks();
  Future<List<EBookCategory>> getCategories();
  Future<List<EBook>> getPreviouslyReadBooks();
}
