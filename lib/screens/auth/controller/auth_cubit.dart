import 'dart:io';

import 'package:black_chat_app/core/constants/shared_pre_constant.dart';
import 'package:black_chat_app/core/services/shared_prefs_service.dart';
import 'package:black_chat_app/firebase/auth/email_auth_service.dart';
import 'package:black_chat_app/firebase/auth/google_auth_service.dart';
import 'package:black_chat_app/firebase/database/user_collections.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.emailAuthService, this.googleauthService)
    : super(AuthInitial());
  final EmailAuthService emailAuthService;
  final GoogleAuthService googleauthService;
  final UserCollections userCollections = UserCollections();
  Future<void> registerWithEmail(
    String email,
    String password,
    String userName,
    String? image,
  ) async {
    try {
      emit(AuthLoading());
      final userCredential = await emailAuthService.register(email, password);
      if (userCredential != null) {
        userCollections.addUser(
          userName,
          image ??
              "https://static.vecteezy.com/system/resources/previews/015/699/372/original/unknown-user-warning-pixel-perfect-gradient-linear-icon-unidentified-internet-user-access-denied-thin-line-color-symbol-modern-style-pictogram-isolated-outline-drawing-vector.jpg",
          email,
        );

        emit(AuthSuccess(userCredential: userCredential));
      } else {
        emit(AuthFailure(errorMassage: "Failed to register this email"));
      }
    } on Exception catch (e) {
      emit(AuthFailure(errorMassage: e.toString()));
    }
  }

  Future<void> loginWithEmail(String email, String password) async {
    try {
      emit(AuthLoading());
      final userCredential = await emailAuthService.login(email, password);
      if (userCredential != null) {
        SharedPrefsService.saveData(
          SharedPreConstant.kIdAuth,
          userCredential.user!.uid,
        );
        emit(AuthSuccess(userCredential: userCredential));
      } else {
        emit(AuthFailure(errorMassage: "Account not found."));
      }
    } on Exception catch (e) {
      emit(AuthFailure(errorMassage: e.toString()));
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      emit(AuthLoading());
      final userCredential = await googleauthService.signIn();
      if (userCredential != null) {
        final user = userCredential.user!;
        await userCollections.addUser(
          user.displayName ?? "user",
          user.photoURL ?? "",
          user.email!,
        );
        emit(AuthSuccess(userCredential: userCredential));
      } else {
        emit(AuthFailure(errorMassage: "Google sign-in failed."));
      }
    } on Exception catch (e) {
      emit(AuthFailure(errorMassage: e.toString()));
    }
  }
}
