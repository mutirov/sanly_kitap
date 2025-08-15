import 'package:sanly_kitap/features/read/domain/entities/mock_book.dart';
import 'package:sanly_kitap/features/read/domain/repositories/store_repository.dart';

class StoreRepositoryImpl implements StoreRepository {
  @override
  Future<List<Book>> getTopBooks() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [Book("1", "Top Book 1"), Book("2", "Top Book 2")];
  }

  @override
  Future<List<Book>> getRecommendedBooks() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [Book("3", "Recommended 1"), Book("4", "Recommended 2")];
  }

  @override
  Future<List<Book>> getNewArrivals() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [Book("5", "New Arrival 1")];
  }

  @override
  Future<List<Book>> getMostRead() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [Book("6", "Most Read 1")];
  }


  @override
  Future<List<Author>> getAuthors() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [Author("1", "Author 1"), Author("2", "Author 2")];
  }

  @override
  Future<List<Book>> getDiscountedBooks() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [Book("7", "Discounted 1")];
  }

   Future<List<Category>> getCategories() async {
   await Future.delayed(const Duration(seconds: 1));
    return mockCategories;
  }
}
