import 'package:black_chat_app/core/common/app_dialogs.dart';
import 'package:black_chat_app/core/constants/app_assets.dart';
import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/core/constants/app_dimensions.dart';
import 'package:black_chat_app/core/utils/validator.dart';
import 'package:black_chat_app/screens/auth/controller/auth_cubit.dart';
import 'package:black_chat_app/screens/auth/widgets/choose_image_ways.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_auth_text_navigation.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_button.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var kForm = GlobalKey<FormState>();

  var userNameConttroller = TextEditingController();

  var emailConttroller = TextEditingController();

  var passwordConttroller = TextEditingController();

  var confirmConttroller = TextEditingController();

  String? imageFile;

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
            Navigator.of(context).pop();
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
                  SizedBox(height: AppDimensions.heightResponsive(context, 30)),
                  Image.asset(
                    AppAssets.logoImage,
                    height: AppDimensions.heightResponsive(context, 50),
                    width: AppDimensions.widthResponsive(context, 50),
                    fit: BoxFit.fill,
                  ),
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: AppDimensions.widthResponsive(context, 60),
                          backgroundImage: imageFile != null
                              ? FileImage(File(imageFile!))
                              : NetworkImage(
                                  "https://static.vecteezy.com/system/resources/previews/015/699/372/original/unknown-user-warning-pixel-perfect-gradient-linear-icon-unidentified-internet-user-access-denied-thin-line-color-symbol-modern-style-pictogram-isolated-outline-drawing-vector.jpg",
                                ),
                        ),
                        Positioned(
                          left: AppDimensions.widthResponsive(context, 60),
                          top: AppDimensions.heightResponsive(context, 60),
                          child: ChooseImageWays(
                            imageFileFun: (p0) {
                              imageFile = p0;
                              setState(() {});
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 24)),
                  Text(
                    "Register",
                    style: TextStyle(
                      color: AppColor.text,
                      fontSize: AppDimensions.widthResponsive(context, 24),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 24)),
                  CustomTextFormFiled(
                    hintText: "userName",
                    validator: (p0) => Validator.validateName(p0),
                    controller: userNameConttroller,
                    colorText: AppColor.textFormFieldText,
                    colorBorder: AppColor.textFormFieldBloder,
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 24)),
                  CustomTextFormFiled(
                    hintText: "Email",
                    validator: (p0) => Validator.validateEmail(p0),
                    controller: emailConttroller,
                    colorText: AppColor.textFormFieldText,
                    colorBorder: AppColor.textFormFieldBloder,
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),
                  CustomTextFormFiled(
                    hintText: "Password",
                    validator: (p0) => Validator.validatePassword(p0),
                    obscureText: true,
                    controller: passwordConttroller,
                    colorText: AppColor.textFormFieldText,
                    colorBorder: AppColor.textFormFieldBloder,
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),
                  CustomTextFormFiled(
                    controller: confirmConttroller,
                    hintText: "Confirm Password",
                    obscureText: true,
                    colorText: AppColor.textFormFieldText,
                    colorBorder: AppColor.textFormFieldBloder,
                    validator: (p0) => Validator.validateConfirmPassword(
                      p0,
                      passwordConttroller.text,
                    ),
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),
                  CustomButton(
                    onPressed: () async {
                      if (kForm.currentState!.validate()) {
                        await context.read<AuthCubit>().registerWithEmail(
                          emailConttroller.text,
                          passwordConttroller.text,
                          userNameConttroller.text,
                          imageFile ?? "",
                        );
                      }
                    },
                    title: "Register",
                    colorText: AppColor.buttonBackground,
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),

                  CustomButton(
                    onPressed: () {
                      context.read<AuthCubit>().signInWithGoogle();
                    },
                    icon: Image.asset(
                      AppAssets.googleIcon,
                      height: 20,
                      width: 20,
                    ),
                    title: "Login With Google",
                    colorButton: AppColor.buttonBackground,
                    colorText: AppColor.textPrimary,
                  ),
                  SizedBox(height: AppDimensions.heightResponsive(context, 16)),
                  Center(
                    child: CustomAuthTextNavigation(
                      text: "already have an account ? ",
                      hyperText: "Login",
                      onTap: () => Navigator.of(context).pop(),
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
