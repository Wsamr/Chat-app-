part of 'auth_cubit.dart';

@immutable
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserCredential userCredential;
  AuthSuccess({required this.userCredential});
}

class AuthFailure extends AuthState {
  final String errorMassage;
  AuthFailure({required this.errorMassage});
}
