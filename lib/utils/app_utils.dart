import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'constants/app_colors.dart';

class Utils {
  static toastMessage(
    String message, {
    Color backgroundColor = Colors.red,
    Color textColor = Colors.white,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: 16.0,
    );
  }

  static errorSnackBar(dynamic title, String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }
}
