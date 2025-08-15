import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/store/data/repositories/fake_book_repo.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_event.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_state.dart';

class StoreBloc extends Bloc<StoreEvent, StoreState> {
  final FakeBookRepository _fakeBookRepository;
  StoreBloc(this._fakeBookRepository) : super(StoreInitial()) {
    on<FetchBooksEvent>((event, emit) async {
      emit(StoreLoading());
      try {
        List<Map<String, String>> books;
        switch (event.category) {
          case 'bestSellers':
            books = _fakeBookRepository.getBestSellers();
            break;
          case 'newArrivals':
            books = _fakeBookRepository.getNewArrivals();
            break;
          case 'recommended':
            books = _fakeBookRepository.getRecommendedBooks();
            break;
          default:
            books = [];
        }
        emit(StoreLoaded(books));
      } catch (e) {
        emit(StoreError('Failed to fetch books: ${e.toString()}'));
      }
    });
  }
}
