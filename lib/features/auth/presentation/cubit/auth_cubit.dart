import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/auth_login_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthLoginUseCase _authLoginUseCase;

  AuthCubit(this._authLoginUseCase) : super(AuthInitial());

  Future<void> login({required AuthParams params}) async {
    emit(AuthLoading());
    final res = await _authLoginUseCase.call(params: params);

    res.fold(
      (failure) => emit(AuthFailed(message: failure.message)),
      (adminData) => emit(AuthSuccess(adminEntity: adminData)),
    );
  }
}
