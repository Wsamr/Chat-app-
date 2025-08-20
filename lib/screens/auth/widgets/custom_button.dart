import 'package:black_chat_app/core/constants/app_assets.dart';
import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/core/constants/app_dimensions.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    super.key,
    this.onPressed,
    this.title,
    this.colorText,
    this.colorButton,
    this.icon,
    this.width,
    this.heightRes,
  });
  void Function()? onPressed;
  String? title;
  Color? colorText;
  Color? colorButton;
  Widget? icon;
  double? width;
  double? heightRes;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: colorButton ?? Colors.white,

        minimumSize: Size(
          width ?? double.infinity,
          heightRes ?? AppDimensions.heightResponsive(context, 45),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
          side: BorderSide(color: AppColor.buttonBackground),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ?? SizedBox(),
          SizedBox(width: 10),
          Text(
            title ?? "",
            style: TextStyle(
              color: colorText ?? AppColor.primary,
              fontSize: AppDimensions.widthResponsive(context, 16),
            ),
          ),
        ],
      ),
    );
  }
}
