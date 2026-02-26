import 'package:flutter/material.dart';

class SizeConfig {
  static double screenWidth = 0;
  static double screenHeight = 0;

  static void initSize(BuildContext context) {
    final mediaSize = MediaQuery.sizeOf(context);
    double width = mediaSize.width;
    double height = mediaSize.height;

    if (width <= 0 || height <= 0) {
      final view = View.of(context);
      width = view.physicalSize.width / view.devicePixelRatio;
      height = view.physicalSize.height / view.devicePixelRatio;
    }

    if (width > 0) {
      screenWidth = width;
    }
    if (height > 0) {
      screenHeight = height;
    }
  }
}

double getRelativeHeight(double percentage) {
  final baseHeight = SizeConfig.screenHeight > 0 ? SizeConfig.screenHeight : 812;
  return percentage * baseHeight;
}

double getRelativeWidth(double percentage) {
  final baseWidth = SizeConfig.screenWidth > 0 ? SizeConfig.screenWidth : 375;
  return percentage * baseWidth;
}
