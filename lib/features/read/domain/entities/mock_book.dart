class Book {
  final String id;
  final String title;

  Book(this.id, this.title);
}

class Author {
  final String id;
  final String name;

  Author(this.id, this.name);
}
class Category {
  final String id;
  final String name;
  final String icon;

  Category({required this.id, required this.name, required this.icon});
}

final List<Category> mockCategories = [
  Category(id: '1', name: 'Romanlar', icon: '📖'),
  Category(id: '2', name: 'Yazgylar', icon: '📝'),
  Category(id: '3', name: 'Çagalar üçin kitaplar', icon: '🧸'),
  Category(id: '4', name: 'Taryh', icon: '🏛️'),
  Category(id: '5', name: 'Ylym we tehnologiýa', icon: '🔬'),
  Category(id: '6', name: 'Saglyk we sport', icon: '💪'),
  Category(id: '7', name: 'Pikirlendiriş / Eseý', icon: '💡'),
  Category(id: '8', name: 'Dil öwrenmek', icon: '🌐'),
  Category(id: '9', name: 'Dini kitaplar', icon: '🕌'),
  Category(id: '10', name: 'Klassik eserler', icon: '📜'),
];
