import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../../core/cache/cache_user_repo.dart';
import '../data/services/auth_services';

part 'appauth_state.dart';

class AppauthCubit extends Cubit<AppauthState> {
  final AuthServices authServices = AuthServices();

  AppauthCubit() : super(AppauthInitial());
  Future<void> signUp({
    required String email,
    required String password,
    required String userName,
  }) async {
    emit(AppauthLoading());
    try {
      await authServices.signUp(
        email: email,
        password: password,
        userName: userName,
      );
      emit(AppauthSuccess());
      CacheUserRepo.login(true);
    } catch (e) {
      emit(AppauthError(message: e.toString()));
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(AppauthLoading());
    try {
      await authServices.login(email: email, password: password);
      emit(AppauthSuccess());
      CacheUserRepo.login(true);
    } catch (e) {
      emit(AppauthError(message: e.toString()));
    }
  }

  logOut() async {
    emit(AppauthLoading());
    await authServices.logOut();
    CacheUserRepo.logOut();
    emit(AppauthSuccess());
  }
}
