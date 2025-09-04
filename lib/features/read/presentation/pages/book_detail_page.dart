import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/core/constants/colors.dart';
import 'package:sanly_kitap/core/widgets/show_app_snackbar.dart';
import 'package:sanly_kitap/features/read/domain/entities/ebook.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_event.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_state.dart';
import 'package:share_plus/share_plus.dart';

class BookDetailPage extends StatelessWidget {
  final EBook eBook;

  const BookDetailPage({super.key, required this.eBook});

  // double _currentRating = 0;
  final int _releaseYear = 2020;
  final int _pageCount = 350;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // ignore: deprecated_member_use
        backgroundColor: Colors.transparent.withOpacity(0.001),
        elevation: 0,
        actions: [
          BlocBuilder<ReadBloc, ReadState>(
            builder: (context, state) {
              final isFavorite =
                  state is ReadLoaded && state.favoriteBooks.contains(eBook);
              return IconButton(
                icon: isFavorite
                    ? const Icon(Icons.favorite, color: Colors.red)
                    : const Icon(Icons.favorite_border, color: Colors.white),
                onPressed: () {
                  context.read<ReadBloc>().add(ToggleFavoriteBookEvent(eBook));
                },
              );
            },
          ),

          IconButton(icon: const Icon(Icons.share, color: Colors.white), onPressed: () {
            final box = context.findRenderObject() as RenderBox?;
            Share.share(
              'Bu kitaba serediň: ${eBook.title}\nLink: https://mybookapp.com/books/${eBook.id}',
              subject: eBook.title,
              sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
            );
          }),
          IconButton(
            icon: const Icon(Icons.cloud_download_rounded, color: Colors.white),
            onPressed: () {
              context.read<ReadBloc>().add(SaveBookForOfflineEvent(eBook));
              showAppSnackBar(context, "Offline okamak ucun yuklendi");
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Arka plan
          Positioned.fill(
            child: Image.asset(
              'assets/images/kitap_kapagi.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Text("surat yuklenmedi"));
              },
            ),
          ),
          // Blur + karartma
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              // ignore: deprecated_member_use
              child: Container(color: Colors.black.withOpacity(0.5)),
            ),
          ),

          // Tüm içerik scrollable
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: kToolbarHeight + 40),

                // Kapak + Başlık + Yazar
                Center(
                  child: Column(
                    children: [
                      Hero(
                        tag: eBook.id,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            eBook.cover,
                            width: 180,
                            height: 260,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 180,
                                height: 260,
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.error,
                                  color: Colors.red,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        eBook.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        eBook.author,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Alt panel
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 5, 5, 73),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          // Alt satır: Çıkış yılı ve sayfa sayısı
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Çykys yyly: $_releaseYear",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 20),
                              Text(
                                "Sahypa: $_pageCount",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // OKU Butonu
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade600,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          icon: const Icon(Icons.menu_book_rounded, size: 26),
                          label: const Text(
                            "Oka",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onPressed: () {
                            print("Oka basyldy: ${eBook.title}");
                          },
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Açıklama
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Kitap Hakynda",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        eBook.description ?? "Kitap hakynda maglumat yok.",
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 30),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Bellikler",
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Scrollable tags
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children:
                              [
                                    'Roman',
                                    'Fantastika',
                                    'Romantasiya',
                                    'Bestseller',
                                  ]
                                  .map(
                                    (bellik) => Padding(
                                      padding: const EdgeInsets.only(
                                        right: 8.0,
                                      ),
                                      child: GestureDetector(
                                        onTap: () {
                                          print("Belliklere basyldy $bellik");
                                        },
                                        child: Chip(
                                          label: Text(bellik),
                                          backgroundColor: AppColors.tags,

                                          labelStyle: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            side: BorderSide(
                                              color: Colors.white.withOpacity(
                                                0.3,
                                              ),
                                            ),
                                          ),
                                          elevation: 4,
                                          shadowColor: Colors.black45,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                        ),
                      ),

                      const SizedBox(height: 30),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Menzes kitaplar",
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 180,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _buildSimilarBookCard("1"),
                            _buildSimilarBookCard("2"),
                            _buildSimilarBookCard("3"),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Helper metods
Widget _buildSimilarBookCard(String bookNumber) {
  return Container(
    width: 120,
    margin: const EdgeInsets.only(right: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.blueGrey.shade800,
    ),
    child: Center(
      child: Text(
        'Similar\nBook $bookNumber',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
    ),
  );
}
