abstract class StoreEvent {}

class FetchBooksEvent extends StoreEvent {}

class SearchBookEvent extends StoreEvent {
  final String query;

  SearchBookEvent(this.query);
}
