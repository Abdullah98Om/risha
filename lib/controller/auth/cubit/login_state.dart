import 'package:equatable/equatable.dart';
import 'package:risha/model/local/session/session_model.dart';

abstract class LoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class LoginInitialState extends LoginState {}

final class LoginLoadingState extends LoginState {}

final class LoginSuccessState extends LoginState {
  final SessionModel session;
  LoginSuccessState({required this.session});
  @override
  List<Object> get props => [session];
}

final class LoginErrorState extends LoginState {
  final String message;
  LoginErrorState({required this.message});
  @override
  List<Object> get props => [message];
}
