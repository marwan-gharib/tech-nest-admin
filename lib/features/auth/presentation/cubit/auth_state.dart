part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthSuccess extends AuthState {
  final AuthAdminEntity? adminEntity;

  AuthSuccess({this.adminEntity});
}

final class AuthFailed extends AuthState {
  final int? status;
  final String message;

  AuthFailed({this.status, required this.message});
}
