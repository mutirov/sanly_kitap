import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/read/domain/repositories/store_repository.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_event.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_state.dart';

class ReadBloc extends Bloc<ReadEvent, ReadState> {
  final StoreRepository repository;

  ReadBloc(this.repository) : super(ReadInitial()) {
    on<FetchAllDataEvent>(_onFetchAllData);
  }

  Future<void> _onFetchAllData(FetchAllDataEvent event, Emitter<ReadState> emit) async {
    emit(ReadLoading());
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
}
