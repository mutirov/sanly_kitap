import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_state.dart';
import 'package:sanly_kitap/features/store/presentation/widgets/book_list_section.dart';
import 'package:sanly_kitap/features/store/presentation/widgets/categories.dart';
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
              const SearchBarWithCart(),
              const MyCarousel(),
              CategoriesWidget(),
              BlocBuilder<StoreBloc, StoreState>(
                builder: (context, state) {
                  if (state is StoreLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is StoreLoaded) {
                    return BookListSection(
                      title: 'Recommended Books',
                      books: state.books,
                    );
                  }
                  if (state is StoreError) {
                    return Center(child: Text('Error: ${state.message}'));
                  } return Center(
                    child: Text('No books available'),
                  );
                },
              ),
              BlocBuilder<StoreBloc, StoreState>(
                builder: (context, state) {
                  if (state is StoreLoading) {
                    return Center(child: CircularProgressIndicator());
                  }if (state is StoreLoaded) {
                    return BookListSection(
                      title: 'Best Sellers',
                      books: state.books,
                    );
                  }
                  if (state is StoreError) {
                    return Center(child: Text('Error: ${state.message}'));
                  }
                  return Center(
                    child: Text('No books available'),
                  );
                },
              ),
              BlocBuilder<StoreBloc, StoreState>(
                builder: (context, state) {
                  if (state is StoreLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is StoreLoaded) {
                    return BookListSection(
                      title: 'Best Sellers',
                      books: state.books,
                    );
                  }
                  if (state is StoreError) {
                    return Center(child: Text('Error: ${state.message}'));
                  }
                  return Center(
                    child: Text('No books available'),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
