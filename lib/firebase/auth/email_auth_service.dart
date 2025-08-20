import 'dart:developer';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';

abstract class EmailAuthService {
  Future<UserCredential?> register(String email, String password);
  Future<UserCredential?> login(String email, String password);
}

class FirebaseEmailAuthService implements EmailAuthService {
  static final user = FirebaseAuth.instance;
  @override
  Future<UserCredential?> register(String email, String password) async {
    final credential = await user.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential;
  }

  @override
  Future<UserCredential?> login(String email, String password) async {
    final credential = await user.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential;
  }
}
