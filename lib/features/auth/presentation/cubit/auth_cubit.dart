import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/auth_login_use_case.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/auth_logout_use_case.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/validate_token_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthLoginUseCase _authLoginUseCase;
  final AuthLogoutUseCase _authLogoutUseCase;
  final ValidateTokenUseCase _validateTokenUseCase;

  AuthCubit(
    this._authLoginUseCase,
    this._authLogoutUseCase,
    this._validateTokenUseCase,
  ) : super(AuthInitial());

  Future<void> login({required AuthParams params}) async {
    emit(AuthLoading());
    final res = await _authLoginUseCase.call(params: params);

    res.fold((failure) {
      emit(
        AuthFailed(
          message: failure is ServerFailure
              ? failure.errModel.message
              : failure.message ?? "",
        ),
      );
    }, (adminData) => emit(AuthSuccess(adminEntity: adminData)));
  }

  Future<void> logout({required String token}) async {
    emit(AuthLoading());
    final res = await _authLogoutUseCase.call(token: token);

    res.fold((failure) {
      emit(
        AuthFailed(
          message: failure is ServerFailure
              ? failure.errModel.message
              : failure.message ?? "",
        ),
      );
    }, (_) => emit(AuthSuccess()));
  }

  Future<void> validateToken({required String token}) async {
    emit(AuthLoading());
    final res = await _validateTokenUseCase.call();

    res.fold((failure) {
      emit(
        AuthFailed(
          message: failure is ServerFailure
              ? failure.errModel.message
              : failure.message ?? "",
        ),
      );
    }, (isValid) => emit(isValid ? Authinticated() : UnAuthinticated()));
  }
}
