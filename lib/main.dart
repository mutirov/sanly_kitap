import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/core/cubit/bottomnavbar_cubit.dart';
import 'package:sanly_kitap/features/core/presentation/main_page.dart';
import 'package:sanly_kitap/features/read/data/repositories/store_repository_impl.dart';
import 'package:sanly_kitap/features/read/domain/repositories/store_repository.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_event.dart';
import 'package:sanly_kitap/features/store/data/repositories/fake_book_repo.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_event.dart';

void main() {
  runApp(const SanlyKitap());
}

class SanlyKitap extends StatelessWidget {
  const SanlyKitap({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => FakeBookRepository()),
        RepositoryProvider<StoreRepository>(
          create: (_) => StoreRepositoryImpl(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => BottomNavBarCubit()),
          BlocProvider(
            create: (context) =>
                StoreBloc(RepositoryProvider.of<FakeBookRepository>(context))
                  ..add(FetchBooksEvent('recommended')),
          ),
          BlocProvider(
            create: (context) =>
                ReadBloc(RepositoryProvider.of<StoreRepository>(context))
                  ..add(FetchAllDataEvent()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Sanly Kitap',
          theme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF121212),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF181818),
              elevation: 0,
            ),
          ),
          home: MainPage(),
        ),
      ),
    );
  }
}
