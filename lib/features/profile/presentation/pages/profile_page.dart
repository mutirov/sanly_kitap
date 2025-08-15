import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/profile/data/repositories/mock_profile_repository.dart';
import 'package:sanly_kitap/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sanly_kitap/features/profile/presentation/bloc/profile_event.dart';
import 'package:sanly_kitap/features/profile/presentation/bloc/profile_state.dart';
import 'package:sanly_kitap/features/profile/presentation/widgets/profile_option_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileBloc(MockProfileRepository())..add(LoadProfileEvent()),
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileError) {
            return Center(child: Text(state.message));
          } else if (state is ProfileLoaded) {
            return _buildProfileContent(context, state);
          }
          return Center(child: Text('Profil bilgileri yüklenemedi.'));
        },
      ),
    );
  }

  Widget _buildProfileContent(BuildContext context, ProfileLoaded state) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 35, bottom: 20),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/images/avatar.png'),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.name,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          state.email,
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Abonelik bitiş tarihi: ${state.subscriptionEnd}',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Material(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // yuvarlak köşe efekti
                      onTap: () {
                        context.read<ProfileBloc>().add(ExtendSubscription());
                        // print('Abonelik uzatma tapped');
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        margin: const EdgeInsets.only(right: 8),
                        child: Center(
                          child: Text(
                            'Abonelik uzatma',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.greenAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Material(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // yuvarlak köşe efekti
                      onTap: () {
                        context.read<ProfileBloc>().add(RedeemGiftCard());
                        print('Abonelik uzatma tapped');
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        margin: const EdgeInsets.only(right: 8),
                        child: Center(
                          child: Text(
                            'Hediye Kartı',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              color: Colors.grey[850],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ProfileOptionTile(
                    icon: Icons.cloud_download_rounded,
                    title: 'Yuklenen e-kitaplar',
                    onTap: () => print('Yuklenenler'),
                  ),
                  Divider(color: Colors.grey[700], height: 1),
                  ProfileOptionTile(
                    icon: Icons.menu_book_rounded,
                    title: 'Halan E-kitaplarym',
                    onTap: () => print('Halan e-kitaplarym tapped'),
                  ),
                  Divider(color: Colors.grey[700], height: 1),
                  ProfileOptionTile(
                    icon: Icons.favorite,
                    title: 'Halan kitaplarym',
                    onTap: () => print('Halan kitaplarym tapped'),
                  ),
                  Divider(color: Colors.grey[700], height: 1),
      
                  ProfileOptionTile(
                    icon: Icons.history,
                    title: 'Sargyt geçmişi',
                    onTap: () => print('Sargyt geçmişi tapped'),
                  ),
                  Divider(color: Colors.grey[700], height: 1),
      
                  ProfileOptionTile(
                    icon: Icons.credit_card,
                    title: 'Kredit Kartlarym',
                    onTap: () => print('Kredit Kartlarym tapped'),
                  ),
                  Divider(color: Colors.grey[700], height: 1),
      
                  ProfileOptionTile(
                    icon: Icons.location_on,
                    title: 'Adreslerim',
                    onTap: () => print('Adreslerim tapped'),
                  ),
                  Divider(color: Colors.grey[700], height: 1),
      
                  ProfileOptionTile(
                    icon: Icons.help_outline,
                    title: 'Goldaw',
                    onTap: () => print('Goldaw tapped'),
                  ),
                ],
              ),
            ),
      
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  print('Çykys tapped');
                  // FirebaseAuth.instance.signOut(); ve login sayfasına yönlendirme
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  'Çykys',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
