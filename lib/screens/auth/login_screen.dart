import 'package:black_chat_app/core/common/app_dialogs.dart';
import 'package:black_chat_app/core/constants/app_assets.dart';
import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/core/constants/app_dimensions.dart';
import 'package:black_chat_app/core/utils/validator.dart';
import 'package:black_chat_app/firebase/auth/email_auth_service.dart';
import 'package:black_chat_app/firebase/auth/google_auth_service.dart';
import 'package:black_chat_app/firebase/database/user_collections.dart';
import 'package:black_chat_app/screens/auth/controller/auth_cubit.dart';
import 'package:black_chat_app/screens/auth/register_screen.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_auth_text_navigation.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_button.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_text_form_filed.dart';
import 'package:black_chat_app/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  var kForm = GlobalKey<FormState>();
  var emailConttroller = TextEditingController();
  var passwordConttroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            AppDialogs.loadingDialog(context);
          } else if (state is AuthFailure) {
            Navigator.of(context).pop();
            AppDialogs.errorDialog(context, state.errorMassage);
          } else if (state is AuthSuccess) {
            Navigator.of(context).pop();
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: AppDimensions.widthResponsive(context, 8),
              right: AppDimensions.widthResponsive(context, 8),
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Form(
              key: kForm,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppDimensions.heightResponsive(context, 50)),
                  Center(
                    child: Image.asset(
                      AppAssets.logoImage,
                      height: AppDimensions.heightResponsive(context, 150),
                      width: AppDimensions.widthResponsive(context, 150),
                      fit: BoxFit.fill,
                    ),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 24)),
                  Text(
                    "Login",
                    style: TextStyle(
                      color: AppColor.text,
                      fontSize: AppDimensions.widthResponsive(context, 32),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 24)),
                  CustomTextFormFiled(
                    hintText: "Email",
                    colorBorder: AppColor.textFormFieldBloder,
                    colorText: AppColor.textFormFieldText,
                    controller: emailConttroller,
                    validator: (p0) => Validator.validateEmail(p0),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),
                  CustomTextFormFiled(
                    hintText: "Password",
                    obscureText: true,
                    colorBorder: AppColor.textFormFieldBloder,
                    colorText: AppColor.textFormFieldText,
                    controller: passwordConttroller,
                    validator: (p0) => Validator.validatePassword(p0),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),

                  CustomButton(
                    onPressed: () async {
                      if (kForm.currentState!.validate()) {
                        await context.read<AuthCubit>().loginWithEmail(
                          emailConttroller.text,
                          passwordConttroller.text,
                        );
                      }
                    },
                    title: "Login",
                    colorText: AppColor.text,
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),

                  CustomButton(
                    onPressed: () async {

                      await context.read<AuthCubit>().signInWithGoogle();

                    },
                    title: "Sign In With Google",
                    colorButton: AppColor.buttonBackground,
                    colorText: AppColor.textPrimary,
                    icon: Image.asset(
                      AppAssets.googleIcon,
                      height: 20,
                      width: 20,
                    ),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),
                  Center(
                    child: CustomAuthTextNavigation(
                      text: "Don`t have an account ? ",
                      hyperText: "Sign Up",
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (context) => AuthCubit(
                              FirebaseEmailAuthService(),
                              FirebaseGoogleAuth(),
                            ),
                            child: RegisterScreen(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
