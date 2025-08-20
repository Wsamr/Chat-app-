import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/core/constants/shared_pre_constant.dart';
import 'package:black_chat_app/core/services/shared_prefs_service.dart';
import 'package:black_chat_app/firebase/auth/email_auth_service.dart';
import 'package:black_chat_app/firebase/auth/google_auth_service.dart';
import 'package:black_chat_app/screens/auth/controller/auth_cubit.dart';
import 'package:black_chat_app/screens/auth/login_screen.dart';
import 'package:black_chat_app/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';

void main() async {
  bool isAuth = false;
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  GoogleAuthService googleAuthService = FirebaseGoogleAuth();
  await googleAuthService.initialize();
  // await SharedPrefsService.removeData(SharedPreConstant.kIdAuth);
  await SharedPrefsService.getData(SharedPreConstant.kIdAuth, String)
      .then((value) {
        if (value != null) {
          isAuth = true;
        }
      })
      .catchError((e) {
        print(e.toString());
      });

  runApp(ChatApp(isAuth: isAuth));
}

class ChatApp extends StatelessWidget {
  ChatApp({super.key, required this.isAuth});
  bool isAuth;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColor.scaffoldBackground),
      home: isAuth
          ? HomeScreen()
          : BlocProvider(
              create: (context) =>
                  AuthCubit(FirebaseEmailAuthService(), FirebaseGoogleAuth()),
              child: LoginScreen(),
            ),
    );
  }
}
