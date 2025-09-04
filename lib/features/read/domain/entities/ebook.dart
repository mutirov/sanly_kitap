class EBook {
  final String id;
  final String title;
  final String author;
  final String cover;
  final String? description;
  final bool isFavorite;

  EBook(
    this.id,
    this.title,
    this.author,
    this.cover,
    this.description, {
    this.isFavorite = false,
  });

  EBook copyWith({
    String? id,
    String? title,
    String? author,
    String? cover,
    String? description,
    bool? isFavorite,
  }) {
    return EBook(
      id ?? this.id,
      title ?? this.title,
      author ?? this.author,
      cover ?? this.cover,
      description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class EAuthor {
  final String id;
  final String name;

  EAuthor(this.id, this.name);
}

class EBookCategory {
  final String id;
  final String name;
  final String icon;

  EBookCategory({required this.id, required this.name, required this.icon});
}
