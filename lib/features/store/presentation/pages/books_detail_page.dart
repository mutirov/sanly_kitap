import 'dart:ui';
import 'package:sanly_kitap/core/constants/colors.dart';
import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_event.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_state.dart';
import 'package:sanly_kitap/features/store/data/models/favorite_book_model.dart';
import 'package:sanly_kitap/features/store/domain/entities/book.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_event.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_state.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:sanly_kitap/features/cart/presentation/pages/cart_page.dart';

class BooksDetailPage extends StatelessWidget {
  final Book book;
  const BooksDetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent.withOpacity(0.001),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          BlocBuilder<FavoriteBloc, FavoriteState>(
            builder: (context, state) {
              bool isFavorite = false;
              if (state is FavoriteLoaded) {
                isFavorite = state.favorites.any((fav) => fav.id == book.id);
              }

              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: () {
                  if (isFavorite) {
                    context.read<FavoriteBloc>().add(RemoveFavorite(book.id));
                  } else {
                    context.read<FavoriteBloc>().add(
                      AddFavorite(FavoriteBookModel.fromEntity(book)),
                    );
                  }
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () async {
              final box = context.findRenderObject() as RenderBox?;
              await Share.share(
                'Bu kitaba serediň: ${book.title}\nLink: https://mybookapp.com/books/${book.id}',
                subject: book.title,
                sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
              );
            },
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              int itemCount = 0;
              if (state is CartLoaded) {
                // Tüm kitapların adetlerini topla
                itemCount = state.items.fold(
                  0,
                  (total, cartItem) => total + cartItem.quantity,
                );
              }

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    onPressed: () {
                      cartWithAppBar(context);
                    },
                  ),
                  if (itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '$itemCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Stack(
                children: [
                  // Arka plan
                  Positioned.fill(
                    child: Image.network(
                      book.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.error, color: Colors.red),
                        );
                      },
                    ),
                  ),
                  Positioned.fill(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(color: Colors.black.withOpacity(0.5)),
                    ),
                  ),
                  // İçerik
                  Column(
                    children: [
                      const SizedBox(height: kToolbarHeight + 40),
                      // Kapak + Başlık + Yazar
                      Center(
                        child: Column(
                          children: [
                            Hero(
                              tag: book.id,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.network(
                                  book.image,
                                  width: 150,
                                  height: 225,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.error,
                                      color: Colors.red,
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              book.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              book.author,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      // ALT PANEL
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Cykys yyly: 2025',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Text(
                                  'Sahypa: 274',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Kitap hakynda:',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Kitap haykynda gysgaca maglumat',
                              style: TextStyle(
                                fontSize: 16,
                                height: 1.5,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 30),
                            Text(
                              "Bellikler",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children:
                                    [
                                          'Roman',
                                          'Fantastika',
                                          'Drama',
                                          'Bestseller',
                                          'Klassika',
                                        ]
                                        .map(
                                          (tag) => Padding(
                                            padding: const EdgeInsets.only(
                                              right: 8.0,
                                            ),
                                            child: Chip(
                                              label: Text(tag),
                                              backgroundColor: AppColors.tags,
                                              labelStyle: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                side: BorderSide(
                                                  color: Colors.white
                                                      .withOpacity(0.3),
                                                ),
                                              ),
                                              elevation: 4,
                                              shadowColor: Colors.black45,
                                            ),
                                          ),
                                        )
                                        .toList(),
                              ),
                            ),
                            const SizedBox(height: 30),
                            Text(
                              "Menzes Kitaplar",
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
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
                ],
              ),
            ),
          ),
          // Alt buton
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.primaries[0],
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${book.discountPrice ?? book.price} TMT',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    if (book.discountPrice != null)
                      Text(
                        '${book.price} TMT',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    // stock durumu
                    Text(
                      'Bar bolan: ${book.stock ?? 3}',
                      style: TextStyle(
                        color: (book.stock ?? 3) > 0
                            ? Colors.greenAccent
                            : Colors.black54,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Material(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(30),
                  child: InkWell(
                    splashColor: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(30),
                    onTap: () {
                      final cartItem = CartItem(
                        bookId: book.id,
                        title: book.title,
                        author: book.author,
                        price: book.discountPrice ?? book.price,
                        imageUrl: book.image,
                        quantity: 1,
                      );

                      context.read<CartBloc>().add(AddToCartEvent(cartItem));
                    },

                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: const [
                          Icon(
                            Icons.shopping_cart,
                            color: Colors.white,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Sebede goş',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void cartWithAppBar(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.appbar,
            title: const Text("Sebedim", style: TextStyle(color: Colors.white)),
          ),
          body: CartPage(),
        ),
      ),
    );
  }
}

// Helper metod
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
        'Menzes \nKitaplar $bookNumber',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
    ),
  );
}
