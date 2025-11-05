part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignInRequested extends AuthEvent {
  final String password;
  final String email;
  AuthSignInRequested(this.email, this.password);
}

final class AuthSignUpRequested extends AuthEvent {
  final String password;
  final String email;
  final String name;
  AuthSignUpRequested(this.password, this.email, this.name);
}

final class AuthSignOutRequested extends AuthEvent {}

final class AuthStateChangesRequested extends AuthEvent {}
