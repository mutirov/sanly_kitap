import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';
import 'package:sanly_kitap/features/read/domain/repositories/ebook_repo.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_event.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_state.dart';

class ReadBloc extends Bloc<ReadEvent, ReadState> {
  final EBookRepo repository;

  ReadBloc(this.repository) : super( ReadInitial()) {
    on<FetchAllDataEvent>(_onFetchAllData);
    on<SelectCategoryEvent>(_onSelectCategory);
    on<ToggleFavoriteBookEvent>(_onToggleFavoriteBook);
    on<SelectTabEvent>(_onSelectTab);
    on<SaveBookForOfflineEvent>(_onSaveBookForOffline);
    on<RemoveOfflineBookEvent>(_onRemoveOfflineBook);
    on<SearchEBookEvent>(_onSearchEBook);
  }

  Future<void> _onFetchAllData(
    FetchAllDataEvent event,
    Emitter<ReadState> emit,
  ) async {
    emit( ReadLoading());
    try {
      final topBooks = await repository.getTopBooks();
      final recommendedBooks = await repository.getRecommendedBooks();
      final newArrivals = await repository.getNewArrivals();
      final mostRead = await repository.getMostRead();
      final categories = await repository.getCategories();
      final authors = await repository.getAuthors();
      final discountedBooks = await repository.getDiscountedBooks();

      emit(ReadLoaded(
        topBooks: topBooks,
        recommendedBooks: recommendedBooks,
        newArrivals: newArrivals,
        mostRead: mostRead,
        categories: categories,
        authors: authors,
        discountedBooks: discountedBooks,
      ));
    } catch (e) {
      emit(ReadError(message: e.toString()));
    }
  }

  void _onSelectCategory(
    SelectCategoryEvent event,
    Emitter<ReadState> emit,
  ) {
    final s = state;
    if (s is ReadLoaded) {
      final selected = s.categories.firstWhere(
        (c) => c.id == event.category,
        orElse: () => s.categories.first,
      );
      emit(s.copyWith(selectedCategory: selected));
    }
  }

  void _onToggleFavoriteBook(
    ToggleFavoriteBookEvent event,
    Emitter<ReadState> emit,
  ) {
    final s = state;
    if (s is ReadLoaded) {
      final favs = Set<EBook>.from(s.favoriteBooks);
      favs.contains(event.eBook) ? favs.remove(event.eBook) : favs.add(event.eBook);
      emit(s.copyWith(favoriteBooks: favs));
    }
  }

  void _onSelectTab(SelectTabEvent event, Emitter<ReadState> emit) {
    final s = state;
    if (s is ReadLoaded) {
      emit(s.copyWith(selectedTab: event.tabName));
    }
  }

  void _onSaveBookForOffline(
    SaveBookForOfflineEvent event,
    Emitter<ReadState> emit,
  ) {
    final s = state;
    if (s is ReadLoaded) {
      final set = Set<EBook>.from(s.offlineBooks)..add(event.eBook);
      emit(s.copyWith(offlineBooks: set));
    }
  }

  void _onRemoveOfflineBook(
    RemoveOfflineBookEvent event,
    Emitter<ReadState> emit,
  ) {
    final s = state;
    if (s is ReadLoaded) {
      final set = Set<EBook>.from(s.offlineBooks)..remove(event.eBook);
      emit(s.copyWith(offlineBooks: set));
    }
  }

  void _onSearchEBook(
    SearchEBookEvent event,
    Emitter<ReadState> emit,
  ) {
    final s = state;
    if (s is ReadLoaded) {
      final query = event.query.toLowerCase();
      final filteredBooks = s.topBooks.where(
        (book) => book.title.toLowerCase().contains(query) ||
                  book.author.toLowerCase().contains(query),
      ).toList();
      emit(s.copyWith(searchedBooks: filteredBooks));
    }
  }
}