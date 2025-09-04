import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_state.dart';
import 'package:sanly_kitap/features/store/presentation/widgets/book_list_section.dart';
import 'package:sanly_kitap/features/store/presentation/widgets/discouted_book_section_list.dart';
import 'package:sanly_kitap/features/store/presentation/widgets/my_carousel.dart';
import 'package:sanly_kitap/features/store/presentation/widgets/searchbar.dart';
class KitapDukany extends StatelessWidget {
  
  const KitapDukany({super.key});
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const MySearchBar(),
              const MyCarousel(),
              const SizedBox(height: 16),
              BlocBuilder<StoreBloc, StoreState>(
                builder: (context, state) {
                  if (state is StoreLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is StoreLoaded) {
                    if (state.books.isEmpty) {
                      return const Center(
                        child: Text('No books found.'),
                      );
                    }
                    return Column(
                      children: [
                        DiscountedBookListSection(
                          title: 'Arzanladylan kitaplar',
                          books: state.books,
                        ),
                        BookListSection(
                          title: 'Recommended Books',
                          books: state.books,
                        ),
                        BookListSection(
                          title: 'Best Sellers',
                          books: state.books,
                        ),
                        BookListSection(
                          title: 'Most Read',
                          books: state.books,
                        ),
                      ],
                    );
                  }
                  if (state is StoreError) {
                    return Center(child: Text('Error: ${state.message}'));
                  }
                  return const Center(
                    child: Text('No books available'),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
