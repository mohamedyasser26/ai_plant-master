part of 'login_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}
final class AuthLoginLoading extends AuthState {}
final class AuthLoginSuccess extends AuthState {
  String uId;
  AuthLoginSuccess({required this.uId});
}
final class AuthLoginFailure extends AuthState {
  String errorMessage;
  AuthLoginFailure({required this.errorMessage});
}

final class PasswordVisibilityState extends AuthState {}

