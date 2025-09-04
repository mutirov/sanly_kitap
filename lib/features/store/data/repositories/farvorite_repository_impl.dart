import 'package:sanly_kitap/features/store/data/data_base/favorite_database.dart';
import 'package:sanly_kitap/features/store/data/models/favorite_book_model.dart';
import 'package:sanly_kitap/features/store/domain/entities/book.dart';
import 'package:sanly_kitap/features/store/domain/repositories/favorite_repostory.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDatabase db;

  FavoriteRepositoryImpl(this.db);

  @override
  Future<void> addFavorite(Book book) async {
    final model = FavoriteBookModel.fromEntity(book);
    await db.insertFavorite(model);
  }

  @override
  Future<void> removeFavorite(int id) async {
    await db.removeFavorite(id);
  }

  @override
  Future<List<FavoriteBookModel>> getFavorites() async {
    final models = await db.getFavorites();
    return models.map((m) => FavoriteBookModel.fromEntity(m)).toList();
  }
}
