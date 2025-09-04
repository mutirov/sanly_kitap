import 'package:equatable/equatable.dart';
import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';

abstract class ReadState extends Equatable {
   const ReadState();
  @override
  List<Object?> get props => [];
}

class ReadInitial extends ReadState {  const ReadInitial(); }
class ReadLoading extends ReadState {  const ReadLoading(); }

class ReadLoaded extends ReadState {
  final List<EBook> topBooks;
  final List<EBook> recommendedBooks;
  final List<EBook> newArrivals;
  final List<EBook> mostRead;
  final List<EBookCategory> categories;
  final List<EAuthor> authors;
  final List<EBook> discountedBooks;
  final EBookCategory? selectedCategory;
  final Set<EBook> favoriteBooks;
  final String? selectedTab;
  final Set<EBook> offlineBooks;
  final List<EBook>? searchedBooks;

   const ReadLoaded({
    required this.topBooks,
    required this.recommendedBooks,
    required this.newArrivals,
    required this.mostRead,
    required this.categories,
    required this.authors,
    required this.discountedBooks,
    this.selectedCategory,
    this.favoriteBooks = const <EBook>{},
    this.selectedTab,
    this.offlineBooks = const <EBook>{},
    this.searchedBooks,
  });

  @override
  List<Object?> get props => [
    topBooks, recommendedBooks, newArrivals, mostRead,
    categories, authors, discountedBooks,
    selectedCategory, favoriteBooks, selectedTab, offlineBooks, searchedBooks,
  ];

  ReadLoaded copyWith({
    List<EBook>? topBooks,
    List<EBook>? recommendedBooks,
    List<EBook>? newArrivals,
    List<EBook>? mostRead,
    List<EBookCategory>? categories,
    List<EAuthor>? authors,
    List<EBook>? discountedBooks,
    EBookCategory? selectedCategory,
    Set<EBook>? favoriteBooks,
    String? selectedTab,
    Set<EBook>? offlineBooks,
    List<EBook>? searchedBooks,
  }) {
    return ReadLoaded(
      topBooks: topBooks ?? this.topBooks,
      recommendedBooks: recommendedBooks ?? this.recommendedBooks,
      newArrivals: newArrivals ?? this.newArrivals,
      mostRead: mostRead ?? this.mostRead,
      categories: categories ?? this.categories,
      authors: authors ?? this.authors,
      discountedBooks: discountedBooks ?? this.discountedBooks,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      favoriteBooks: favoriteBooks ?? this.favoriteBooks,
      selectedTab: selectedTab ?? this.selectedTab,
      offlineBooks: offlineBooks ?? this.offlineBooks,
      searchedBooks: searchedBooks ?? this.searchedBooks,
    );
  }
}

class ReadError extends ReadState {
  final String message;
   ReadError({required this.message});
  @override
  List<Object?> get props => [message];
}

