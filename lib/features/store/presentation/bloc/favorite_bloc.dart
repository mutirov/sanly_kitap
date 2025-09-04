import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/store/data/models/favorite_book_model.dart';
import 'package:sanly_kitap/features/store/domain/repositories/favorite_repostory.dart';
import 'favorite_event.dart';
import 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FavoriteRepository repository;

  FavoriteBloc(this.repository) : super(FavoriteInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<AddFavorite>(_onAddFavorite);
    on<RemoveFavorite>(_onRemoveFavorite);
  }

  Future<void> _onLoadFavorites(
      LoadFavorites event, Emitter<FavoriteState> emit) async {
    emit(FavoriteLoading());
    try {
      final favs = await repository.getFavorites();
      emit(FavoriteLoaded(favs));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> _onAddFavorite(
      AddFavorite event, Emitter<FavoriteState> emit) async {
    if (state is FavoriteLoaded) {
      await repository.addFavorite(event.book);
      final updatedList = List<FavoriteBookModel>.from((state as FavoriteLoaded).favorites)
        ..add(event.book);
      emit(FavoriteLoaded(updatedList));
    }
  }

  Future<void> _onRemoveFavorite(
      RemoveFavorite event, Emitter<FavoriteState> emit) async {
    if (state is FavoriteLoaded) {
      await repository.removeFavorite(event.bookId);
      final updatedList = List<FavoriteBookModel>.from((state as FavoriteLoaded).favorites)
        ..removeWhere((b) => b.id == event.bookId);
      emit(FavoriteLoaded(updatedList));
    }
  }
}
