import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  CustomIconButton({super.key, this.onPressed, this.icon});
  void Function()? onPressed;
  IconData? icon;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: CircleAvatar(
        backgroundColor: AppColor.secondary,
        child: Icon(
          icon ?? Icons.phone_android_outlined,
          color: AppColor.primaryLight,
        ),
      ),
    );
  }
}
