part of 'community_cubit.dart';

sealed class CommunityState extends Equatable {
  const CommunityState();

  @override
  List<Object> get props => [];
}

final class CommunityInitialState extends CommunityState {}

final class CommunityLoadedState extends CommunityState {
  final List<CommunityModel> communties;
  const CommunityLoadedState({required this.communties});

  @override
  List<Object> get props => [communties];
}

final class CommunityEmptyState extends CommunityState {}

final class CommunityErrorState extends CommunityState {
  final String message;
  const CommunityErrorState({required this.message});
}
