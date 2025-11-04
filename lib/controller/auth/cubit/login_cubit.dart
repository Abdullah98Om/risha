import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/controller/auth/cubit/login_state.dart';
import '../../../servicies/auth_services.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthService authService;

  LoginCubit(this.authService) : super(LoginInitialState());

  Future<void> login(String email, String password) async {
    emit(LoginLoadingState()); // تغيير الحالة إلى تحميل قبل بدء العملية

    final data = await authService.login(email: email, password: password);
    data.fold((failure) {
      emit(LoginErrorState(message: failure.message));
    }, (session) {
      authService.saveSession(
          token: session.token,
          refresh: session.refreshToken,
          userID: session.user.id);
      emit(LoginSuccessState(session: session));
    });
  }
}
