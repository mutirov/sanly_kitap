import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:sanly_kitap/features/core/cubit/bottomnavbar_cubit.dart';
import 'package:sanly_kitap/features/read/presentation/pages/read_page.dart';
import 'package:sanly_kitap/features/store/presentation/pages/store_page.dart';
import 'package:sanly_kitap/features/profile/presentation/pages/profile_page.dart';
class MainPage extends StatelessWidget {
   MainPage({super.key});

  final List<Widget> _pages = [
    KitapDukany(),
    //StorePage(),
    ReadPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BottomNavBarCubit, int>(
        builder: (context, index) {
          return _pages[index];
        },
      ),
      bottomNavigationBar: BlocBuilder<BottomNavBarCubit, int>(
        builder: (context, state) {
          return Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 42, 41, 41), //backgroundcolor
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(.1),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15.0,
                  vertical: 8,
                ),
                child: GNav(
                  rippleColor: Colors.grey[800]!,
                  hoverColor: Colors.grey[700]!,
                  gap: 8,
                  activeColor: Colors.white,
                  iconSize: 24,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  duration: const Duration(milliseconds: 400),
                  tabBackgroundColor: Colors.grey[800]!,
                  color: Colors.grey[400]!,
                  tabs: const [
                    GButton(icon: Icons.store, text: 'Kitap Dükany'),
                   // GButton(icon: Icons.store, text: 'Store'),
                    GButton(icon: Icons.menu_book_outlined, text: 'E-kitap'),
                    GButton(icon: Icons.person, text: 'Profile'),
                  ],
                  selectedIndex: state,
                  onTabChange: (index) {
                    context.read<BottomNavBarCubit>().changeTab(index);
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
