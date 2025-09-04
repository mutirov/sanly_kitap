import 'package:sanly_kitap/features/store/data/models/favorite_book_model.dart';
import 'package:sanly_kitap/features/store/domain/repositories/favorite_repostory.dart';

class FavoriteUseCases {
  final FavoriteRepository repo;

  FavoriteUseCases(this.repo);

  Future<void> add(FavoriteBookModel book) => repo.addFavorite(book);
  Future<void> remove(int id) => repo.removeFavorite(id);
  Future<List<FavoriteBookModel>> getAll() => repo.getFavorites();
}
