import 'package:sanly_kitap/features/read/data/mock/mock_categories.dart';
import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';

Future<List<EBook>> mockTopBooks() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return [
    EBook(
      "1",
      "Top Book 1",
      "Author 1",
      "https://picsum.photos/id/1011/200/300",
      "An epic journey through a world full of adventures and mysteries.",
    ),
    EBook(
      "2",
      "Top Book 2",
      "Author 2",
      "https://picsum.photos/id/1012/200/300",
      "A thrilling mystery that will keep you on the edge of your seat.",
    ),
    EBook(
      "3",
      "Top Book 3",
      "Author 3",
      "https://picsum.photos/id/1013/200/300",
      "A touching story about friendship, love, and self-discovery.",
    ),
    EBook(
      "4",
      "Top Book 4",
      "Author 4",
      "https://picsum.photos/id/1014/200/300",
      "Explore a magical world filled with fantasy and wonder.",
    ),
    EBook(
      "5",
      "Top Book 5",
      "Author 5",
      "https://picsum.photos/id/1015/200/300",
      "An inspiring tale of courage and determination in difficult times.",
    ),
  ];
}

Future<List<EBook>> mockRecommendedBooks() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return [
    EBook(
      "6",
      "Recommended 1",
      "Author 6",
      "https://picsum.photos/id/1021/200/300",
      "A heartwarming story of friendship and loyalty.",
    ),
    EBook(
      "7",
      "Recommended 2",
      "Author 7",
      "https://picsum.photos/id/1022/200/300",
      "Discover secrets in a gripping thriller full of twists.",
    ),
    EBook(
      "8",
      "Recommended 3",
      "Author 8",
      "https://picsum.photos/id/1023/200/300",
      "A fantasy epic where heroes face impossible challenges.",
    ),
    EBook(
      "9",
      "Recommended 4",
      "Author 9",
      "https://picsum.photos/id/1024/200/300",
      "A beautiful tale of love, hope, and resilience.",
    ),
    EBook(
      "10",
      "Recommended 5",
      "Author 10",
      "https://picsum.photos/id/1025/200/300",
      "An adventure that spans worlds and tests courage.",
    ),
  ];
}

Future<List<EBook>> mockNewArrivals() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return [
    EBook(
      "11",
      "New Arrival 1",
      "Author 11",
      "https://picsum.photos/id/1031/200/300",
      "The latest bestseller from a critically acclaimed author.",
    ),
    EBook(
      "12",
      "New Arrival 2",
      "Author 12",
      "https://picsum.photos/id/1032/200/300",
      "A fresh fantasy saga with an unforgettable cast of characters.",
    ),
    EBook(
      "13",
      "New Arrival 3",
      "Author 13",
      "https://picsum.photos/id/1033/200/300",
      "A modern thriller that keeps you guessing until the last page.",
    ),
    EBook(
      "14",
      "New Arrival 4",
      "Author 14",
      "https://picsum.photos/id/1034/200/300",
      "A moving story of family, love, and personal growth.",
    ),
    EBook(
      "15",
      "New Arrival 5",
      "Author 15",
      "https://picsum.photos/id/1035/200/300",
      "An exciting new adventure that blends mystery and magic.",
    ),
  ];
}

Future<List<EBook>> mockMostRead() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return [
    EBook(
      "16",
      "Most Read 1",
      "Author 16",
      "https://picsum.photos/id/1041/200/300",
      "A classic novel that has captivated readers for generations.",
    ),
    EBook(
      "17",
      "Most Read 2",
      "Author 17",
      "https://picsum.photos/id/1042/200/300",
      "A timeless story full of intrigue, drama, and unforgettable characters.",
    ),
    EBook(
      "18",
      "Most Read 3",
      "Author 18",
      "https://picsum.photos/id/1043/200/300",
      "An epic saga that explores love, war, and destiny.",
    ),
    EBook(
      "19",
      "Most Read 4",
      "Author 19",
      "https://picsum.photos/id/1044/200/300",
      "A gripping tale of adventure and survival against all odds.",
    ),
    EBook(
      "20",
      "Most Read 5",
      "Author 20",
      "https://picsum.photos/id/1045/200/300",
      "An inspiring story of resilience, courage, and human spirit.",
    ),
  ];
}

Future<List<EBook>> mockDiscountedBooks() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return [
    EBook(
      "21",
      "Discounted 1",
      "Author 21",
      "https://picsum.photos/id/1051/200/300",
      "Get this amazing book at a special discounted price!",
    ),
    EBook(
      "22",
      "Discounted 2",
      "Author 22",
      "https://picsum.photos/id/1052/200/300",
      "A limited-time offer on this popular title.",
    ),
    EBook(
      "23",
      "Discounted 3",
      "Author 23",
      "https://picsum.photos/id/1053/200/300",
      "A heartwarming story available now at a discount.",
    ),
    EBook(
      "24",
      "Discounted 4",
      "Author 24",
      "https://picsum.photos/id/1054/200/300",
      "Enjoy this fantasy adventure for less.",
    ),
    EBook(
      "25",
      "Discounted 5",
      "Author 25",
      "https://picsum.photos/id/1055/200/300",
      "Grab this exciting thriller at a special price.",
    ),
  ];
}

Future<List<EAuthor>> mockAuthors() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return [EAuthor("1", "Author 1"), EAuthor("2", "Author 2")];
}

Future<List<EBookCategory>> mockGetCategories() async {
  await Future.delayed(const Duration(seconds: 1));
  return mockCategories;
}

@override
Future<List<EBook>> mockPreviouslyReadBooks() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return [
    EBook(
      "1",
      "Previously Read 1",
      "Author 1",
      "https://picsum.photos/id/1001/200/300",
      "A captivating story that lingers in the mind.",
    ),
    EBook(
      "2",
      "Previously Read 2",
      "Author 2",
      "https://picsum.photos/id/1002/200/300",
      "An unforgettable journey through time and space.",
    ),
    EBook(
      "3",
      "Previously Read 3",
      "Author 3",
      "https://picsum.photos/id/1003/200/300",
      "A tale of love, loss, and redemption.",
    ),
    EBook(
      "4",
      "Previously Read 4",
      "Author 4",
      "https://picsum.photos/id/1004/200/300",
      "A gripping thriller that keeps you on the edge of your seat.",
    ),
    EBook(
      "5",
      "Previously Read 5",
      "Author 5",
      "https://picsum.photos/id/1005/200/300",
      "A heartwarming story that celebrates the human spirit.",
    ),
  ];
}
