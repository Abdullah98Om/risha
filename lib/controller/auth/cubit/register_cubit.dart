import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/servicies/auth_services.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthService _authService;
  RegisterCubit(this._authService) : super(RegisterInitialState());

  void register({
    required String email,
    required String password,
    required String phone,
    required String firstName,
    required String lastName,
  }) async {
    if (email.isEmpty ||
        password.isEmpty ||
        phone.isEmpty ||
        firstName.isEmpty ||
        lastName.isEmpty) {
      return;
    }
    emit(RegisterLoadingState());
    try {
      final response = await _authService.register(
        email: email,
        password: password,
        phone: phone,
        firstName: firstName,
        lastName: lastName,
      );
      response.fold((fuiler) {
        emit(RegisterErrorState(message: fuiler.message));
      }, (create) {
        if (create) {
          emit(const RegisterSuccessState());
        }
      });
    } catch (e) {
      emit(RegisterErrorState(message: e.toString()));
    }
  }
}
