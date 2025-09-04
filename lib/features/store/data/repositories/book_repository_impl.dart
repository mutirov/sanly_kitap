import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sanly_kitap/features/store/data/models/book_model.dart';
import 'package:sanly_kitap/features/store/domain/entities/book.dart';
import 'package:sanly_kitap/features/store/domain/repositories/book_repository.dart';

class BookRepositoryImpl implements BookRepository {
  final String baseUrl;

  BookRepositoryImpl({required this.baseUrl});

  @override
  Future<List<Book>> getBooks() async {
    final response = await http.get(Uri.parse('$baseUrl/books'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => BookModel.fromMap(e).toEntity()).toList();
    } else {
      throw Exception('Failed to fetch books');
    }
  }

  @override
  Future<Book> getBookDetails(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/books/$id'));
    if (response.statusCode == 200) {
      return BookModel.fromMap(json.decode(response.body)).toEntity();
    } else {
      throw Exception('Failed to fetch book details');
    }
  }

  @override
  Future<List<Book>> searchBooks(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/books?search=$query'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => BookModel.fromMap(e).toEntity()).toList();
    } else {
      throw Exception('Failed to search books');
    }
  }

  @override
  Future<List<Book>> filterBooksByCategory(String categoryId) async {
    final response =
        await http.get(Uri.parse('$baseUrl/books?category=$categoryId'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => BookModel.fromMap(e).toEntity()).toList();
    } else {
      throw Exception('Failed to filter books by category');
    }
  }

  @override
  Future<List<Book>> filterBooksByLanguage(String languageCode) async {
    final response =
        await http.get(Uri.parse('$baseUrl/books?language=$languageCode'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => BookModel.fromMap(e).toEntity()).toList();
    } else {
      throw Exception('Failed to filter books by language');
    }
  }

  @override
  Future<List<Book>> getDiscountedBooks() async {
    final response = await http.get(Uri.parse('$baseUrl/books?discounted=true'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => BookModel.fromMap(e).toEntity()).toList();
    } else {
      throw Exception('Failed to get discounted books');
    }
  }
}


