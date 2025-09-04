import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';

class EBookUsecases {
  final EBookRepository repository;

  EBookUsecases(this.repository);

  Future<List<EBook>> getEBooks() => repository.getEBooks();
  Future<EBook> getEBookDetails(String id) => repository.getEBookDetails(id);
  Future<List<EBook>> getTopBooks() => repository.getTopBooks();
  Future<List<EBook>> getRecommendedBooks() => repository.getRecommendedBooks();
  Future<List<EBook>> getNewArrivals() => repository.getNewArrivals();
  Future<List<EBook>> getMostRead() => repository.getMostRead();
  Future<List<EAuthor>> getAuthors() => repository.getAuthors();
  Future<void> searchEBook(String query) => repository.searchEBook(query);
  Future<void> filterEBookByCategory(String categoryId) =>
      repository.filterEBookByCategory(categoryId);
  Future<void> filterEBookByLanguage(String languageCode) =>
      repository.filterEBookByLanguage(languageCode);
  Future<void> downloadEBook(EBook book) => repository.downloadEBook(book);
  Future<bool> isDownloaded(String bookId) => repository.isDownloaded(bookId);
  Future<File> getDownloadedFile(String bookId) =>
      repository.getDownloadedFile(bookId);
  Future<void> saveLastReadPage(String bookId, int page) =>
      repository.saveLastReadPage(bookId, page);
  Future<int> getLastReadPage(String bookId) =>
      repository.getLastReadPage(bookId);
}
