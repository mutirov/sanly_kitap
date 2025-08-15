import 'package:flutter/material.dart';
import 'package:sanly_kitap/features/read/domain/entities/mock_book.dart';

class HorizontalBooksList extends StatelessWidget {
  final String title;
  final List<Book> books;
  final VoidCallback? onSeeAll;
  final Function(Book) onBookTap;

  const HorizontalBooksList({
    super.key,
    required this.title,
    required this.books,
    required this.onBookTap,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) return  Container(child: Center(child: Text("No Books Available")),);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık ve "Tümünü Gör"
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (onSeeAll != null)
                  TextButton(
                    onPressed: onSeeAll,
                    child: const Text("Tümünü Gör"),
                  ),
              ],
            ),
          ),
      
          // Kitap listesi
          SizedBox(
            height: 200, // kitap kart yüksekliği
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return GestureDetector(
                  onTap: () => onBookTap(book),
                  child: Container(
                    width: 120,
                    margin: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Kitap kapağı
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          // child: Image.network(
                          //   book.coverUrl,
                          //   height: 160,
                          //   width: 120,
                          //   fit: BoxFit.cover,
                          //   errorBuilder: (_, __, ___) => Container(
                          //     height: 160,
                          //     width: 120,
                          //     color: Colors.grey.shade300,
                          //     child: const Icon(Icons.book, size: 40),
                          //   ),
                          // ),
                        ),
                        const SizedBox(height: 4),
                        // Kitap adı
                        Text(
                          book.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
