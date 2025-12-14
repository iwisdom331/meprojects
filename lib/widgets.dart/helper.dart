import 'package:flutter/material.dart';

class Helper {
  static getHeight(double height, BuildContext context) {
    return (height / 896) * MediaQuery.of(context).size.height;
  }

  static getWidth(double width, BuildContext context) {
    return (width / 414) * MediaQuery.of(context).size.width;
  }
}
