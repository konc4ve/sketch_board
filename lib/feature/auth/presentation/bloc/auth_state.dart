part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthAuthenticated extends AuthState {
  final UserEntity user;

  AuthAuthenticated({required this.user});
}

final class AuthUnauthenticated extends AuthState {
  AuthUnauthenticated();
}

final class AuthError extends AuthState {
  final String errorMessage;
  final AuthErrorType? errorType; 
  AuthError({required this.errorMessage, this.errorType});
}


enum AuthErrorType {
  registration,
  login,
}