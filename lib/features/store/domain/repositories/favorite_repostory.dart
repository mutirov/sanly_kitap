import 'package:sanly_kitap/features/store/data/models/favorite_book_model.dart';

abstract class FavoriteRepository {
  Future<void> addFavorite(FavoriteBookModel book);
  Future<void> removeFavorite(int id);
  Future<List<FavoriteBookModel>> getFavorites();
}
