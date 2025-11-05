import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';

class AppRouterNotifier extends ChangeNotifier {
  AuthState _authState = AuthInitial();
  final AuthBloc _authBloc;
  late final StreamSubscription _sub;

  AppRouterNotifier({required AuthBloc authBloc}) : _authBloc = authBloc {
    _authState = _authBloc.state;

    _sub = _authBloc.stream.listen((state) {
      _authState = state;
      notifyListeners();
    });
  }
  bool get isAuthenticated => _authState is AuthAuthenticated;

  AuthState get authState => _authState;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
