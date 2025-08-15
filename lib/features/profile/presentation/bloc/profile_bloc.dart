import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/profile/data/repositories/mock_profile_repository.dart';
import 'package:sanly_kitap/features/profile/presentation/bloc/profile_event.dart';
import 'package:sanly_kitap/features/profile/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final MockProfileRepository _mockProfileRepository;
  ProfileBloc(this._mockProfileRepository) : super(ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<ExtendSubscription>(_onExtendSubscription);
    on<RedeemGiftCard>(_onRedeemGiftCard);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    try {
      final data = await _mockProfileRepository.getProfileData();
      emit(
        ProfileLoaded(
          name: data['name'],
          email: data['email'],
          subscriptionEnd: data['subscriptionEnd'],
          avatar: data['avatar'],
        ),
      );
    } catch (e) {
      emit(ProfileError('Profil yüklenirken bir hata oluştu: $e'));
    }
  }

  Future<void> _onExtendSubscription(
    ExtendSubscription event,
    Emitter<ProfileState> emit,
  ) async {
    if (state is! ProfileLoaded)
      return; //Şu anki state ProfileLoaded değilse, bu fonksiyonu çalıştırma.
    final currentState = state as ProfileLoaded;

    final success = await _mockProfileRepository.extendSubscription();
    if (success) {
      print('Abunalyk üstünlikli uzaldyldy');
      // meselem abunalygy bir yyl uzadyp bilers
      emit(
        ProfileLoaded(
          name: currentState.name,
          email: currentState.email,
          subscriptionEnd: '01/01/2027',
          avatar: currentState.avatar,
        ),
      );
    } else {
      print('Abunalyk uzaldylanda kynçylyk ýüze çykdy');
      emit(ProfileError('Abunalyk uzaldylanda kynçylyk ýüze çykdy'));
    }
  }

  Future<void> _onRedeemGiftCard(
    RedeemGiftCard event,
    Emitter<ProfileState> emit,
  ) async {
    if (state is! ProfileLoaded)
      return; //Şu anki state ProfileLoaded değilse, bu fonksiyonu çalıştırma.
    final currentState = state as ProfileLoaded;

    // Mock kodu, gerçek uygulamada kullanıcıdan alınan kodu kullanmalısınız
    const mockMode = 'ABC123';
    final success = await _mockProfileRepository.redeemGiftCard(mockMode);

    if (success) {
      print('Sowat kartochka üstünlikli ulanyldy');
      emit(
        ProfileLoaded(
          name: currentState.name,
          email: currentState.email,
          subscriptionEnd: '31/12/2025',
          avatar: currentState.avatar,
        ),
      );
    } else {
      print('Sowat kartochka ulanylanda kynçylyk ýüze çykdy');
      emit(ProfileError('Sowat kartochka ulanylanda kynçylyk ýüze çykdy'));
    }
  }
}
