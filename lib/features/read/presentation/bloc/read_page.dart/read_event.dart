import 'package:equatable/equatable.dart';
import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';

abstract class ReadEvent extends Equatable {
  const ReadEvent();
  @override
  List<Object?> get props => [];
}

class FetchAllDataEvent extends ReadEvent {}

class SelectCategoryEvent extends ReadEvent {
  final String category;

  const SelectCategoryEvent(this.category);
}

class ToggleFavoriteBookEvent extends ReadEvent {
  final EBook eBook;
  const ToggleFavoriteBookEvent(this.eBook);
}

class SelectTabEvent extends ReadEvent {
  final String tabName;

  const SelectTabEvent(this.tabName);
}

class SaveBookForOfflineEvent extends ReadEvent {
  final EBook eBook;

  const SaveBookForOfflineEvent(this.eBook);
}

class RemoveOfflineBookEvent extends ReadEvent {
  final EBook eBook;

  const RemoveOfflineBookEvent(this.eBook);
}


class SearchEBookEvent extends ReadEvent {
  final String query;

  const SearchEBookEvent(this.query);
}