import 'package:black_chat_app/core/constants/app_dimensions.dart';
import 'package:flutter/material.dart';

class CustomTextFormFiled extends StatelessWidget {
  CustomTextFormFiled({
    super.key,
    this.hintText,
    this.controller,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
    this.colorBorder,
    this.colorText,
    this.onChanged,
    this.onFieldSubmitted,
  });
  Widget? suffixIcon;
  bool obscureText;
  TextInputType? keyboardType;
  String? hintText;
  String? Function(String?)? validator;
  TextEditingController? controller;
  Color? colorBorder;
  Color? colorText;
  void Function(String)? onFieldSubmitted;
  Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      validator: validator,
      controller: controller,
      keyboardType: keyboardType,
      onFieldSubmitted: onFieldSubmitted,
      style: TextStyle(color: colorBorder ?? Colors.lightGreenAccent),
      obscureText: obscureText,
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        suffixIconColor: colorBorder ?? Colors.white,
        hint: Text(
          hintText ?? "",
          style: TextStyle(
            color: colorText ?? Colors.white,
            fontSize: AppDimensions.widthResponsive(context, 18),
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: colorBorder ?? Colors.white, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: colorBorder ?? Colors.lightGreenAccent),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.deepOrange),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.deepOrange),
        ),
      ),
    );
  }
}
