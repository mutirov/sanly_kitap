import '../../domain/entities/book.dart';

class FavoriteBookModel extends Book {
  FavoriteBookModel({
    required super.id,
    required super.title,
    required super.author,
    required super.price,
    required super.image,
    super.isFavorite,
  });

  // Entity'den model oluşturma
  factory FavoriteBookModel.fromEntity(Book book) {
    return FavoriteBookModel(
      id: book.id,
      title: book.title,
      author: book.author,
      price: book.price,
      image: book.image,
      isFavorite: true, // favoriye ekleniyor
    );
  }

  // Map -> DB kaydı
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'price': price,
      'image': image,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  // DB kaydından model
  factory FavoriteBookModel.fromMap(Map<String, dynamic> map) {
    return FavoriteBookModel(
      id: map['id'],
      title: map['title'],
      author: map['author'],
      price: map['price'] is int ? (map['price'] as int).toDouble() : map['price'],
      image: map['image'],
      isFavorite: map['isFavorite'] == 1,
    );
  }

  // Gerekirse entity’ye geri dön
  Book toEntity() {
    return Book(
      id: id,
      title: title,
      author: author,
      price: price,
      image: image,
      isFavorite: isFavorite,
    );
  }
}
