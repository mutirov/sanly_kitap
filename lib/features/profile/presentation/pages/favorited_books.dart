import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/core/widgets/confirmation_dialog.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_event.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_state.dart';
import 'package:sanly_kitap/features/store/presentation/pages/books_detail_page.dart';

class FavoritedBooks extends StatelessWidget {
  const FavoritedBooks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.orange,
        title: const Text('Favorited Books'),
      ),
      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteLoaded) {
            final favorites = state.favorites;
            if (favorites.isEmpty) {
              return const Center(child: Text('Halanan kitaplaryna goşulan kitap ýok'));
            }
            return ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final book = favorites[index];
                return Padding(
                  padding: const EdgeInsets.all(12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => BooksDetailPage(book: book),
                        ),
                      );
                    },
                    child: Card.filled(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          // Kitap resmi
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              bottomLeft: Radius.circular(16),
                            ),
                            child: Image.network(
                              book.image,
                              width: 100,
                              height: 120,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.broken_image, size: 100),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Kitap bilgileri ve fiyat
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 8,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    book.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    book.author,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      if (book.discountPrice != null)
                                        Text(
                                          "${book.discountPrice} TMT",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.orange,
                                          ),
                                        ),
                                      const SizedBox(width: 8),
                                      Text(
                                        "${book.price} TMT",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: book.discountPrice != null
                                              ? Colors.grey
                                              : Colors.orange,
                                          decoration: book.discountPrice != null
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              showConfirmationDialog(
                                context: context,
                                contentText: '"${book.title}" kitabyny halananlardan öçürmek isleýärsiňizmi?',
                                onConfirm: () {
                                  context.read<FavoriteBloc>().add(
                                    RemoveFavorite(book.id),
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.favorite, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

