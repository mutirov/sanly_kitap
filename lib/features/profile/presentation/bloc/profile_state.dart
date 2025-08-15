abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final String name;
  final String email;
  final String subscriptionEnd;
  final String avatar;

  ProfileLoaded({
    required this.name,
    required this.email,
    required this.subscriptionEnd,
    required this.avatar,
  });
}

class ProfileError extends ProfileState {
  final String message;

  ProfileError(this.message);
}
