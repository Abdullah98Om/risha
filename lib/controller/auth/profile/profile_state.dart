part of 'profile_cubit.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

final class ProfileInitialState extends ProfileState {}

final class ProfileLoadingState extends ProfileState {}

final class ProfileErrorState extends ProfileState {
  final String message;
  const ProfileErrorState({required this.message});
  @override
  List<Object> get props => [message];
}

final class ProfileSuccessState extends ProfileState {
  final UserModel user;
  const ProfileSuccessState({required this.user});
  @override
  List<Object> get props => [user];
}
