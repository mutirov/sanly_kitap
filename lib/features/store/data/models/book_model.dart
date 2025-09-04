import '../../domain/entities/book.dart';

class BookModel extends Book {
  BookModel({
    required super.id,
    required super.title,
    required super.author,
    required super.price,
    required super.image,
    super.description,
    super.discountPrice,
    super.language,
    super.category,
    super.stock,
    super.isFavorite,
    super.isbn,
    super.publisher,
    super.publicationYear,
    super.pageCount,
    super.format,
    super.averageRating,
    super.reviewCount,
    super.tags,
  });

  /// JSON → Model
  factory BookModel.fromMap(Map<String, dynamic> map) {
    return BookModel(
      id: map['id'] is int ? map['id'] : int.parse(map['id'].toString()),
      title: map['title'] ?? '',
      author: map['author'] ?? '',
      price: (map['price'] is int)
          ? (map['price'] as int).toDouble()
          : (map['price'] as num).toDouble(),
      image: map['image'] ?? '',
      description: map['description'],
      discountPrice: map['discountPrice'] != null
          ? (map['discountPrice'] as num).toDouble()
          : null,
      language: map['language'],
      category: map['category'],
      stock: map['stock'],
      isFavorite: map['isFavorite'] == 1 || map['isFavorite'] == true,
      isbn: map['isbn'],
      publisher: map['publisher'],
      publicationYear: map['publicationYear'],
      pageCount: map['pageCount'],
      format: map['format'],
      averageRating: map['averageRating'] != null
          ? (map['averageRating'] as num).toDouble()
          : null,
      reviewCount: map['reviewCount'],
      tags: map['tags'] != null
          ? List<String>.from(map['tags'])
          : null,
    );
  }

  /// Model → JSON
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'price': price,
      'image': image,
      'description': description,
      'discountPrice': discountPrice,
      'language': language,
      'category': category,
      'stock': stock,
      'isFavorite': isFavorite ? 1 : 0,
      'isbn': isbn,
      'publisher': publisher,
      'publicationYear': publicationYear,
      'pageCount': pageCount,
      'format': format,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'tags': tags,
    };
  }

  /// Entity → Model
  factory BookModel.fromEntity(Book book) {
    return BookModel(
      id: book.id,
      title: book.title,
      author: book.author,
      price: book.price,
      image: book.image,
      description: book.description,
      discountPrice: book.discountPrice,
      language: book.language,
      category: book.category,
      stock: book.stock,
      isFavorite: book.isFavorite,
      isbn: book.isbn,
      publisher: book.publisher,
      publicationYear: book.publicationYear,
      pageCount: book.pageCount,
      format: book.format,
      averageRating: book.averageRating,
      reviewCount: book.reviewCount,
      tags: book.tags,
    );
  }

  /// Model → Entity
  Book toEntity() {
    return Book(
      id: id,
      title: title,
      author: author,
      price: price,
      image: image,
      description: description,
      discountPrice: discountPrice,
      language: language,
      category: category,
      stock: stock,
      isFavorite: isFavorite,
      isbn: isbn,
      publisher: publisher,
      publicationYear: publicationYear,
      pageCount: pageCount,
      format: format,
      averageRating: averageRating,
      reviewCount: reviewCount,
      tags: tags,
    );
  }
}
