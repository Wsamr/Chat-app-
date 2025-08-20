import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/core/constants/app_dimensions.dart';
import 'package:flutter/material.dart';

class CustomAuthTextNavigation extends StatelessWidget {
  CustomAuthTextNavigation({super.key, this.text, this.hyperText, this.onTap});
  String? text;
  String? hyperText;
  void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: text ?? ""),
            TextSpan(
              text: hyperText ?? "",
              style: TextStyle(
                color: AppColor.primary,
                fontSize: AppDimensions.widthResponsive(context, 16),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          style: TextStyle(
            color: AppColor.buttonBackground,
            fontSize: AppDimensions.widthResponsive(context, 16),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
