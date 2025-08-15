import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_state.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/categories_listview.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/e_my_carousel.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/e_searchbar.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/horizontal_book_list.dart';

class ReadPage extends StatelessWidget {
  const ReadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<ReadBloc, ReadState>(
        builder: (context, state) {
          if (state is ReadLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ReadLoaded) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  ESearchbar(),
                  CategoriesListView(),
                  EMyCarousel(),
                  HorizontalBooksList(title: 'En Çok Okunanlar', books: state.mostRead, onBookTap: (book) {}),
                ],
              ),
            );
          } else {
            return const Center(child: Text('Error'));
          }
        },
      ),
    );
  }
}
