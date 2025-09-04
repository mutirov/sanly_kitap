import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/read/domain/repositories/ebook_repo.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/categories/categories_event.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/categories/categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final EBookRepo eBookRepository;
  CategoriesBloc(this.eBookRepository) : super(CategoriesLoading()) {
    on<FetchCategoriesEvent>(_onFetchCategories);
  }

  void _onFetchCategories(
    FetchCategoriesEvent event,
    Emitter<CategoriesState> emit,
  ) async {
    try {
      final categories = await eBookRepository.getCategories();
      emit(CategoriesLoaded(categories));
    } catch (e) {
      emit(CategoriesError("Bolumler yuklenemedi"));
    }
  }
}
