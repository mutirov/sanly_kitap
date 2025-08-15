abstract class StoreState {}

class StoreInitial extends StoreState {}

class StoreLoading extends StoreState {}

class StoreLoaded extends StoreState {
  final List<Map<String, String>> books;

  StoreLoaded(this.books);
}

class StoreError extends StoreState {
  final String message;

  StoreError(this.message);
}
