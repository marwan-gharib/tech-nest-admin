import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/auth_login_use_case.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/auth_logout_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthLoginUseCase _authLoginUseCase;
  final AuthLogoutUseCase _authLogoutUseCase;

  AuthCubit(this._authLoginUseCase, this._authLogoutUseCase)
    : super(AuthInitial());

  Future<void> login({required AuthParams params}) async {
    emit(AuthLoading());
    final result = await _authLoginUseCase.call(params: params);

    result.fold((l) {
      if (l is ServerFailure) {
        emit(
          AuthFailed(
            status: l.errModel.statusCode,
            message: l.errModel.message,
          ),
        );
      } else {
        emit(AuthFailed(message: l.message ?? ""));
      }
    }, (r) => emit(AuthSuccess(adminEntity: r)));
  }

  Future<void> logout({required String token}) async {
    emit(AuthLoading());
    final result = await _authLogoutUseCase.call(token: token);

    result.fold((l) {
      if (l is ServerFailure) {
        emit(
          AuthFailed(
            status: l.errModel.statusCode,
            message: l.errModel.message,
          ),
        );
      } else {
        emit(AuthFailed(message: l.message ?? ""));
      }
    }, (r) => emit(AuthSuccess()));
  }
}
