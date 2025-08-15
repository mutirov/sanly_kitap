abstract class StoreEvent {}

class FetchBooksEvent extends StoreEvent {
  final String category;

  FetchBooksEvent(this.category);
}
