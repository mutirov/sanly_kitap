import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/core/constants/colors.dart';
import 'package:sanly_kitap/features/cart/data/data_sources/cart_database.dart';
import 'package:sanly_kitap/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:sanly_kitap/features/cart/domain/repositories/cart_repository.dart';
import 'package:sanly_kitap/features/cart/domain/usecase/cart_usecases.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_event.dart';
import 'package:sanly_kitap/features/store/data/data_base/favorite_database.dart';
import 'package:sanly_kitap/features/store/data/repositories/farvorite_repository_impl.dart';
import 'package:sanly_kitap/features/store/data/repositories/mock_book_repository_impl.dart';
import 'package:sanly_kitap/features/store/domain/repositories/book_repository.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_bloc.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/favorite_event.dart';
import 'package:sanly_kitap/features/store/presentation/bloc/store_bloc.dart';
import 'package:sanly_kitap/core/cubit/bottomnavbar_cubit.dart';
import 'package:sanly_kitap/core/presentation/main_page.dart';
import 'package:sanly_kitap/features/read/data/repositories/ebook_repo_impl.dart';
import 'package:sanly_kitap/features/read/domain/repositories/ebook_repo.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/categories/categories_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/categories/categories_event.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_event.dart';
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
        // RepositoryProvider<BookRepository>(create: (_) => BookRepositoryImpl()),
        RepositoryProvider<EBookRepo>(create: (_) => EBookRepoImpl()),
        RepositoryProvider<CartRepository>(
          create: (_) => CartRepositoryImpl(CartDatabase.instance),
        ),
        RepositoryProvider<CartUseCases>(
          create: (context) => CartUseCases(context.read<CartRepository>()),
        ),
        RepositoryProvider<BookRepository>(
          create: (context) => FakeBookRepositoryImpl(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => BottomNavBarCubit()),
          // BlocProvider(
          //   create: (context) =>
          //       StoreBloc(RepositoryProvider.of<BookRepository>(context)),
          // ),
          BlocProvider(
            create: (_) =>
                StoreBloc(FakeBookRepositoryImpl())..add(FetchBooksEvent()),
          ),

          BlocProvider(
            create: (context) =>
                ReadBloc(RepositoryProvider.of<EBookRepo>(context))
                  ..add(FetchAllDataEvent()),
          ),
          BlocProvider(
            create: (context) =>
                CategoriesBloc(RepositoryProvider.of<EBookRepo>(context))
                  ..add(FetchCategoriesEvent()),
          ),
          BlocProvider<CartBloc>(
            create: (context) => CartBloc(
              context.read<CartUseCases>(), // usecase’i Bloc’a veriyoruz
            )..add(LoadCartEvent()), // ilk yüklemede sepeti çek
          ),
          BlocProvider(
            create: (context) =>
                FavoriteBloc(FavoriteRepositoryImpl(FavoriteDatabase.instance))..add(LoadFavorites()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Sanly Kitap',
          theme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: AppColors.scaffoldBackground,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.appbar,
              elevation: 0,
            ),
          ),
          home: MainPage(),
        ),
      ),
    );
  }
}
