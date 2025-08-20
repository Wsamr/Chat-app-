
import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/core/constants/app_dimensions.dart';
import 'package:flutter/material.dart';

class AppDialogs {
  static loadingDialog(BuildContext context) {
    return showDialog(
      // barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: AppDimensions.widthResponsive(context, 15)),
              Text(
                "Loading",
                style: TextStyle(
                  color: AppColor.primary,
                  fontSize: AppDimensions.widthResponsive(context, 15),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static errorDialog(BuildContext context, String errorMessage) {
    return showDialog(
      // barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text(
            errorMessage,
            style: TextStyle(
              color: AppColor.error,
              fontSize: AppDimensions.widthResponsive(context, 15),
            ),
          ),
        );
      },
    );
  }
}
