import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';


class ConstantApp {

  static bool isDefaultMenu = false;

  static double getWidth(BuildContext context) {
    return MediaQuery
        .sizeOf(context)
        .width;
  }

  static double getHeight(BuildContext context) {
    return MediaQuery
        .sizeOf(context)
        .height;
  }

  static double getTextSize(BuildContext context) {
    var width = MediaQuery
        .sizeOf(context)
        .width;
    var height = MediaQuery
        .sizeOf(context)
        .height;
    return MediaQuery
        .sizeOf(context)
        .width / MediaQuery
        .sizeOf(context)
        .height;
  }

  static TextStyle getTextStyle({
    required BuildContext context,
    Color? color,
    double size = 10,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return TextStyle(
      color: color ?? Colors.black87,
      fontSize: getTextSize(context) * size,
      fontFamily: "Dubai",
      fontWeight: fontWeight,
      decorationColor: Colors.black87,
    );
  }

  static final isWebMobile = kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);

  // static bool isTab(BuildContext context) {
  //   if (!Platform.isWindows && !Platform.isMacOS && MediaQuery.of(context).size.width <= 800) {
  //     return true;
  //   }
  //   return false;
  // }

}