import 'package:flutter/material.dart';
import 'package:sanly_kitap/core/constants/colors.dart';

void showAppSnackBar(
  BuildContext context,
  String message, {
  Color backgroundColor = AppColors.snackBarBackground,
  Duration duration = const Duration(seconds: 2),
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.all(12),
      duration: duration,
    ),
  );
}
