import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class GoogleAuthService {
  Future<void> initialize();
  Future<UserCredential?> signIn();
}

class FirebaseGoogleAuth implements GoogleAuthService {
  static final google = GoogleSignIn.instance;
  @override
  Future<void> initialize() async {
    bool isGoogleSignInInitialized = false;
    try {
      await google.initialize(
        serverClientId:
            "1070036994029-37jcntqphusfka3t9fgaept57vs0tvf8.apps.googleusercontent.com",
      );
      isGoogleSignInInitialized = true;
      print("✅ GoogleSignIn initialized");
    } catch (e) {
      print('❌ Failed to initialize Google Sign-In: $e');
    }
  }

  @override
  Future<UserCredential?> signIn()async {
    try {
      await InternetAddress.lookup('google.com');
      print("متصل بالإنترنت ✅");

      final googleAccount = await google.authenticate();

      if (googleAccount == null) {
        print("⚠️ Google Sign-In canceled");
        return null;
      }
      final auth = googleAccount.authentication;
      final credintal = GoogleAuthProvider.credential(idToken: auth.idToken);
      log("sign in success");
      final userCred = await FirebaseAuth.instance.signInWithCredential(
        credintal,
      );
      
      return userCred;
    } on SocketException catch (_) {
      print("مفيش إنترنت ❌");
      throw Exception("No Have Internet");
    }
  }
}
