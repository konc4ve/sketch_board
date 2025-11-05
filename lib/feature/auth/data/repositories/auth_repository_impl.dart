import 'package:firebase_auth/firebase_auth.dart';
import 'package:sketch_board/feature/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:sketch_board/feature/auth/domain/entities/user_entity.dart';
import 'package:sketch_board/feature/auth/domain/exeptions/auth_exception.dart';
import 'package:sketch_board/feature/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDatasource _firebaseAuthDatasource;
  AuthRepositoryImpl({required FirebaseAuthDatasource firebaseAuthDatasource})
    : _firebaseAuthDatasource = firebaseAuthDatasource;

  @override
  Future<void> signOut() async {
    await _firebaseAuthDatasource.signOut();
  }

  @override
  Stream<UserEntity?> get authStateChanges =>
      _firebaseAuthDatasource.authStateChanges.map((firebaseUser) {
        if (firebaseUser == null) {
          return null;
        }
        return UserEntity(
          email: firebaseUser.email!,
          id: firebaseUser.uid,
          name: firebaseUser.displayName ?? '',
        );
      });

  @override
  Future<UserEntity> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final cred = await _firebaseAuthDatasource.signIn(
        email: email,
        password: password,
      );
      final user = cred.user!;

      return UserEntity(
        email: user.email!,
        id: user.uid,
        name: user.displayName!,
      );
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          throw InvalidEmailException();
        case 'invalid-credential':
          throw InvalidCredentialException();
        case 'channel-error':
          throw ChannelErrorException();
        case 'user-not-found': 
          throw UserNotFoundException(); 
        default:
          throw Exception(e.toString());
      }
    }
  }

  @override
  Future<UserEntity> signUpWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    try {
      final cred = await _firebaseAuthDatasource.createAccount(
        email: email,
        password: password,
      );
      final user = cred.user!;

      await _firebaseAuthDatasource.updateUsername(username: name);

      await user.reload();
      final updatedUser = _firebaseAuthDatasource.currentUser!;

      return UserEntity(
        email: updatedUser.email!,
        id: updatedUser.uid,
        name: updatedUser.displayName ?? '',
      );
    } on FirebaseException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw UserAlreadyExistException();
        case 'invalid-email':
          throw InvalidEmailException();
        case 'weak-password':
          throw InvalidCredentialException();
        default:
          throw ChannelErrorException();
      }
    }
  }
}
