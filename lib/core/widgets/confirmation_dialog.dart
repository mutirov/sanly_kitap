import 'package:flutter/material.dart';
import 'package:sanly_kitap/core/constants/colors.dart';

Future<void> showConfirmationDialog({
  required BuildContext context,
  required String contentText,
  String cancelText = 'Yok',
  String confirmText = 'Hawa',
  VoidCallback? onConfirm,
  bool barrierDismissible = true,
  Color? backgroundColor,
}) async {
  return showDialog<void>(
    context: context,
    // barrierDismissible: barrierDismissible, // kullanıcı dışarı tıklayarak kapatabilir mi?
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: backgroundColor ?? AppColors.alertDialogBackground,
        content: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(contentText, style: TextStyle(fontSize: 17),),
        ),
        actions: <Widget>[
          TextButton(
            child: Text(cancelText, style: TextStyle(fontSize: 16),),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: Text(confirmText, style: TextStyle(fontSize: 16),),
            onPressed: () {
              if (onConfirm != null) {
                onConfirm();
              }
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
