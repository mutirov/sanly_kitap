import 'package:sanly_kitap/features/store/domain/entities/book.dart';

abstract class StoreState {}

class StoreInitial extends StoreState {}

class StoreLoading extends StoreState {}

class StoreLoaded extends StoreState {
  final List<Book> books;
  StoreLoaded(this.books);
}

class StoreError extends StoreState {
  final String message;
  StoreError(this.message);
}
