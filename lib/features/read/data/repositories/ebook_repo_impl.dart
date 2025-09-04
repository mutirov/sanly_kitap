import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';
import 'package:sanly_kitap/features/read/domain/repositories/ebook_repo.dart';
import 'package:sanly_kitap/features/read/mock/mock_ebooks.dart';


// burada normalde gercek bir veri kaynagi olmasi gerekiyor
// dio kullanarak bir http istegi atilabilir
class EBookRepoImpl implements EBookRepo {
  @override
  Future<List<EBook>> getTopBooks() {
    return mockTopBooks();
  }

  @override
  Future<List<EBook>> getRecommendedBooks() {
    return mockRecommendedBooks();
  }

  @override
  Future<List<EBook>> getMostRead() {
    return mockMostRead();
  }

  @override
  Future<List<EBook>> getNewArrivals() {
    return mockNewArrivals();
  }

  @override
  Future<List<EAuthor>> getAuthors() {
    return mockAuthors();
  }

  @override
  Future<List<EBook>> getDiscountedBooks() {
    return mockDiscountedBooks();
  }

  @override
  Future<List<EBookCategory>> getCategories() {
    return mockGetCategories();
  }

  @override
  Future<List<EBook>> getPreviouslyReadBooks() {
    return mockPreviouslyReadBooks();
  }
}
