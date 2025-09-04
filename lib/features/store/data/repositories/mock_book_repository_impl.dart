import '../../domain/entities/book.dart';
import '../../domain/repositories/book_repository.dart';
import 'dart:async';
import '../models/book_model.dart';

class FakeBookRepositoryImpl implements BookRepository {
  // Fake kitap listesi
  final List<BookModel> _books = [
    BookModel(
      id: 1,
      title: "Flutter ile Mobil Uygulama",
      author: "Ahmet Yılmaz",
      price: 120.0,
      image: "https://picsum.photos/301/200",
      description: "Flutter kullanarak mobil uygulama geliştirme rehberi.",
      category: "Teknoloji",
      language: "tr",
      stock: 10,
      averageRating: 4.5,
      reviewCount: 12,
      tags: ["flutter", "dart", "mobile"],
    ),
    BookModel(
      id: 2,
      title: "Dart Programlama",
      author: "Ayşe Demir",
      price: 90.0,
      image: "https://picsum.photos/302/200",
      description: "Dart dilini öğrenmek için başlangıç kitabı.",
      category: "Programlama",
      language: "tr",
      stock: 5,
      discountPrice: 70.0,
      averageRating: 4.2,
      reviewCount: 8,
      tags: ["dart", "backend"],
    ),
    BookModel(
      id: 3,
      title: "Artificial Intelligence Basics",
      author: "John Smith",
      price: 150.0,
      image: "https://picsum.photos/300/200",
      description: "Introduction to artificial intelligence concepts.",
      category: "AI",
      language: "en",
      stock: 15,
      averageRating: 4.8,
      reviewCount: 22,
      tags: ["ai", "ml", "data"],
    ),
  ];

  @override
  Future<List<Book>> getBooks() async {
    await Future.delayed(Duration(milliseconds: 500)); // Fake API delay
    return _books;
  }

  @override
  Future<Book> getBookDetails(String id) async {
    await Future.delayed(Duration(milliseconds: 300));
    return _books.firstWhere((book) => book.id.toString() == id);
  }

  @override
  Future<List<Book>> searchBooks(String query) async {
    await Future.delayed(Duration(milliseconds: 400));
    return _books
        .where(
          (book) =>
              book.title.toLowerCase().contains(query.toLowerCase()) ||
              book.author.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  @override
  Future<List<Book>> filterBooksByCategory(String categoryId) async {
    await Future.delayed(Duration(milliseconds: 300));
    return _books.where((book) => book.category == categoryId).toList();
  }

  @override
  Future<List<Book>> filterBooksByLanguage(String languageCode) async {
    await Future.delayed(Duration(milliseconds: 300));
    return _books.where((book) => book.language == languageCode).toList();
  }

  @override
  Future<List<Book>> getDiscountedBooks() async {
    await Future.delayed(Duration(milliseconds: 300));
    return _books.where((book) => book.discountPrice != null).toList();
  }
}
