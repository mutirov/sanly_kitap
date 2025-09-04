import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_event.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_state.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/horizontal_book_list.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/top_tabs_widget.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/e_my_carousel.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/e_searchbar.dart';
import 'package:sanly_kitap/features/read/presentation/widgets/vertical_listview.dart';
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
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    ESearchbar(),
                    TopTabsWidget(
                      tabs: const ['Baş sahypa', 'Yuklenenler', 'Halananlar'],
                      selectedTab: state.selectedTab ?? 'Baş sahypa',
                      onTabSelected: (tab) {
                        context.read<ReadBloc>().add(SelectTabEvent(tab));
                      },
                    ),
                    buildTabContent(context, state),
                  ],
                ),
              ),
            );
          } else {
            return const Center(child: Text('Error'));
          }
        },
      ),
    );
  }

  Widget buildTabContent(BuildContext context, ReadLoaded state) {
    switch (state.selectedTab ?? 'Baş sahypa') {
      case 'Baş sahypa':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            EMyCarousel(),
            const SizedBox(height: 16),
            SizedBox(height: 16),
            HorizontalBookList(
              title: 'Maslahat Kitaplar',
              eBooks: state.recommendedBooks,
            ),
            HorizontalBookList(
              title: 'In kop okalanlar',
              eBooks: state.mostRead,
            ),
            HorizontalBookList(
              title: 'Taze gelenler',
              eBooks: state.newArrivals,
            ),
            HorizontalBookList(
              title: 'In koop halananlara gosulan kitaplar',
              eBooks: state.topBooks,
            ),
            VerticalBookList(
              title: 'Dunyade Top bolanlar',
              books: state.discountedBooks,
            ),
          ],
        );
      case 'Yuklenenler':
        return HorizontalBookList(
          title: 'Yuklenenler',
          eBooks: state.offlineBooks.toList(),
        ); // offline kitapları burada gösterebilirsin
      case 'Halananlar':
        return HorizontalBookList(
          title: 'Halananlar',
          eBooks: state.favoriteBooks.toList(),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
