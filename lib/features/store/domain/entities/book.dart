class Book {
  final int id;
  final String title;
  final String author;
  final double price;
  final String image;
  final String? description;
  final double? discountPrice;
  final String? language;
  final String? category;
  final int? stock;
  final bool isFavorite;

  // Ek alanlar
  final String? isbn;
  final String? publisher;
  final int? publicationYear;
  final int? pageCount;
  final String? format;
  final double? averageRating;
  final int? reviewCount;
  final List<String>? tags;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.image,
    this.description,
    this.discountPrice,
     this.language,
     this.category,
    this.stock,
    this.isFavorite = false,
    this.isbn,
    this.publisher,
    this.publicationYear,
    this.pageCount,
    this.format,
    this.averageRating,
    this.reviewCount,
    this.tags,
  });

  Book copyWith({
    int? id,
    String? title,
    String? author,
    String? image,
    double? price,
    double? discountPrice,
    String? description,
    String? language,
    String? category,
    int? stock,
    bool? isFavorite,
    String? isbn,
    String? publisher,
    int? publicationYear,
    int? pageCount,
    String? format,
    double? averageRating,
    int? reviewCount,
    List<String>? tags,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      image: image ?? this.image,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      description: description ?? this.description,
      language: language ?? this.language,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      isFavorite: isFavorite ?? this.isFavorite,
      isbn: isbn ?? this.isbn,
      publisher: publisher ?? this.publisher,
      publicationYear: publicationYear ?? this.publicationYear,
      pageCount: pageCount ?? this.pageCount,
      format: format ?? this.format,
      averageRating: averageRating ?? this.averageRating,
      reviewCount: reviewCount ?? this.reviewCount,
      tags: tags ?? this.tags,
    );
  }
}

