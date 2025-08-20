import 'package:flutter/material.dart';

class AppDimensions {
  static double widthResponsive(
    BuildContext context,
    double width, {
    double baseLine = 428.0,
  }) {
    double widthScreen = MediaQuery.of(context).size.width;
    return (width / baseLine) * widthScreen;
  }

  static double heightResponsive(
    BuildContext context,
    double height, {
    double baseLine = 926.0,
  }) {
    double heightScreen = MediaQuery.of(context).size.height;
    return (height / baseLine) * heightScreen;
  }
}
