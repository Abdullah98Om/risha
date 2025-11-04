part of 'register_cubit.dart';

sealed class RegisterState extends Equatable {
  const RegisterState();

  @override
  List<Object> get props => [];
}

final class RegisterInitialState extends RegisterState {}

final class RegisterLoadingState extends RegisterState {}

final class RegisterSuccessState extends RegisterState {
  // final UserModel user;
  const RegisterSuccessState();
  @override
  List<Object> get props => [];
}

final class RegisterErrorState extends RegisterState {
  final String message;
  const RegisterErrorState({required this.message});
  @override
  List<Object> get props => [message];
}
