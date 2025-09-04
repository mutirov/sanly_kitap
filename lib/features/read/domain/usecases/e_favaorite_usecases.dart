abstract class EFavoritesUsecases {
  final EFavoriteRepository repository;

  EFavoritesUsecases(this.repository);

  Future<List<EBook>> getFavoriteEBooks() => repository.getFavoriteEBooks();
  Future<void> addEBookToFavorites(String id) =>
      repository.addEBookToFavorites(id);
  Future<void> removeEBookFromFavorites(String id) =>
      repository.removeEBookFromFavorites(id);
}
