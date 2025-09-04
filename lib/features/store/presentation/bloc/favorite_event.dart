import 'package:equatable/equatable.dart';
import 'package:sanly_kitap/features/store/data/models/favorite_book_model.dart';

abstract class FavoriteEvent extends Equatable {
  const FavoriteEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoriteEvent {}

class AddFavorite extends FavoriteEvent {
  final FavoriteBookModel book;
  const AddFavorite(this.book);

  @override
  List<Object?> get props => [book];
}

class RemoveFavorite extends FavoriteEvent {
  final int bookId;
  const RemoveFavorite(this.bookId);

  @override
  List<Object?> get props => [bookId];
}
