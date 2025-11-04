import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:risha/model/user/user_model.dart';
import 'package:risha/servicies/auth_services.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final AuthService _authService;
  ProfileCubit(this._authService) : super(ProfileInitialState()) {
    getUser();
  }

  getUser() async {
    emit(ProfileLoadingState());
    final response = await _authService.getUser();

    response.fold((failure) {
      emit(ProfileErrorState(message: failure.message));
    }, (user) {
      emit(ProfileSuccessState(user: user));
    });
  }

  logout() {
    _authService.logout();
  }

  updateProfile(String fname, String lname, String phone) async {
    if (state is ProfileSuccessState) {
      final currentUser = (state as ProfileSuccessState).user;
      final updatedUser = currentUser.copyWith(
        firstName: fname,
        lastName: lname,
        phone: phone,
      );
      emit(ProfileLoadingState());
      Future.delayed(const Duration(minutes: 3));

      final response = await _authService.updateProfile(updatedUser);

      response.fold((failure) {
        emit(ProfileErrorState(message: failure.message));
        // ✅ نرجع للمستخدم السابق لو حصل خطأ
        emit(ProfileSuccessState(user: currentUser));
      }, (done) {
        emit(ProfileSuccessState(user: updatedUser));
      });
    }
  }

  uploadImageProfile(String img) async {
    final response = await _authService.uploadImageProfile(img);
    final currentUser = (state as ProfileSuccessState).user;
    response.fold((failure) {
      emit(ProfileErrorState(message: failure.message));
      // ✅ نرجع للمستخدم السابق لو حصل خطأ
      emit(ProfileSuccessState(user: currentUser));
    }, (image) {
      if (image != "") {
        final updatedUser = currentUser.copyWith(image: image);

        emit(ProfileSuccessState(user: updatedUser));
      }
    });
  }
}
