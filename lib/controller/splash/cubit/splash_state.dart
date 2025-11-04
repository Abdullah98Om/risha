part of 'splash_cubit.dart';

sealed class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object> get props => [];
}

final class SplashInitialState extends SplashState {}

final class SplashLoggingState extends SplashState {}

final class SplashNotLoggingState extends SplashState {}
