import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:risha/core/di/dependancy_injection.dart';
// import 'package:risha/core/utility/storage/storage_key.dart';
// import 'package:risha/core/utility/storage/storage_services.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  // final StorageServices _storageServices = getIt<StorageServices>();

  SplashCubit() : super(SplashInitialState()) {
    Future.delayed(const Duration(seconds: 2), initla);
  }

  initla() {
    // final isLoggedIN = _storageServices.getValue(AppStorageKey.accessToken);
    // isLoggedIN != null
    //     ?
    emit(SplashLoggingState())
        // : emit(SplashNotLoggingState())
        ;
  }
}
