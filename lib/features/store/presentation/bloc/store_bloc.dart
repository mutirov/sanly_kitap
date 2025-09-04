import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/store/domain/entities/book.dart';
import 'package:sanly_kitap/features/store/domain/repositories/book_repository.dart';
import 'store_event.dart';
import 'store_state.dart';

class StoreBloc extends Bloc<StoreEvent, StoreState> {
  final BookRepository _bookRepository;
  List<Book> _allBooks = [];

  StoreBloc(this._bookRepository) : super(StoreInitial()) {
on<FetchBooksEvent>((event, emit) async {
  emit(StoreLoading());
  try {
    _allBooks = await _bookRepository.getBooks();
    emit(StoreLoaded(_allBooks));
  } catch (e) {
    emit(StoreError('Failed to fetch books: $e'));
  }
});


    on<SearchBookEvent>((event, emit) async {
      emit(StoreLoading());
      try {
        final query = event.query.toLowerCase();
        final filtered = _allBooks
            .where((book) =>
                book.title.toLowerCase().contains(query) ||
                book.author.toLowerCase().contains(query))
            .toList();
        emit(StoreLoaded(filtered));
      } catch (e) {
        emit(StoreError('Failed to search books: $e'));
      }
    });
  }
}
