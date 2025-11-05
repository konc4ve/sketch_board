import 'package:firebase_auth/firebase_auth.dart';
import 'package:sketch_board/feature/auth/domain/exeptions/auth_exception.dart';

abstract interface class FirebaseAuthDatasource {
  Future<void> signOut();

  Stream<User?> get authStateChanges;
  User? get currentUser;
  Future<UserCredential> signIn({
    required String email,
    required String password,
  });

  Future<UserCredential> createAccount({
    required String email,
    required String password,
  });

  Future<void> updateUsername({required String username});
}

class FirebaseAuthDatasourceImpl implements FirebaseAuthDatasource {
  final FirebaseAuth _firebaseAuth;

  FirebaseAuthDatasourceImpl({required FirebaseAuth firebaseAuth})
    : _firebaseAuth = firebaseAuth;

  @override
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw Exception('Ошибка выхода из аккаунта');
    }
  }

  @override
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  @override
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException {
      rethrow;
    } catch (e) {
      throw UnknownAuthException();
    }
  }

  @override
  Future<UserCredential> createAccount({
    required String email,
    required String password,
  }) async {
    try {
      return await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException {
      rethrow;
    } catch (e) {
      throw UnknownAuthException();
    }
  }

  @override
  User? get currentUser => _firebaseAuth.currentUser;

  @override
  Future<void> updateUsername({required String username}) async {
    try {
      await currentUser?.updateDisplayName(username);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
