import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:sketch_board/feature/auth/domain/entities/user_entity.dart';
import 'package:sketch_board/feature/auth/domain/exeptions/auth_exception.dart';
import 'package:sketch_board/feature/auth/domain/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;


  AuthBloc({required AuthRepository authRepository})
    : _authRepository = authRepository,

      super(AuthInitial()) {
    on<AuthStateChangesRequested>(_onAuthStateChangesRequested);
    on<AuthSignInRequested>(_onAuthSignInRequested);
    on<AuthSignUpRequested>(_onAuthSignUpRequested);
    on<AuthSignOutRequested>(_onAuthSignOutRequested);
  }

  Future<void> _onAuthStateChangesRequested(
    AuthStateChangesRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await emit.forEach<UserEntity?>(
        _authRepository.authStateChanges,
        onData: (user) {
          if (user != null) {
            return AuthAuthenticated(user: user);
          } else {
            return AuthUnauthenticated();
          }
        },
      );
    } catch (e) {
      throw Exception('Ошибка с чтением изменений аутентификации');
    }
  }

  Future<void> _onAuthSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await _authRepository.signOut();
    emit(AuthUnauthenticated());
  }

  Future<void> _onAuthSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.signUpWithEmailAndPassword(
        event.name,
        event.email,
        event.password,
      );
      emit(AuthAuthenticated(user: user));
    } on AuthException catch (e) {
      emit(
        AuthError(
          errorMessage: e.message,
          errorType: AuthErrorType.registration,
        ),
      );
    } catch (e) {
      emit(AuthError(errorMessage: e.toString()));
    }
  }

  Future<void> _onAuthSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.signInWithEmailAndPassword(
        event.email,
        event.password,
      );
      emit(AuthAuthenticated(user: user));
    } on AuthException catch (e) {
      emit(AuthError(errorMessage: e.message, errorType: AuthErrorType.login));
    } catch (e) {
      emit(AuthError(errorMessage: e.toString()));
    }
  }
}
