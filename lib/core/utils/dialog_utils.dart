import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

class DialogUtils {
  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showLoading({
    required BuildContext context,
    required String message,
  }) {

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  message,
                  style: AppStyles.medium18Header,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  static void showMessage({
    required BuildContext context,
    String title = '',
    required String message,
    String? posActionText,
    VoidCallback? posAction,
    String? negActionText,
    VoidCallback? negAction,
  }) {
    List<Widget> actions = [];
    if (posActionText != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            posAction?.call();
          },
          child: Text(
            posActionText,
            style: AppStyles.medium16White,
          ),
        ),
      );
    }
    if (negActionText != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            negAction?.call();
          },
          child: Text(
            negActionText,
            style: AppStyles.medium16White,
          ),
        ),
      );
    }
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.all(20),
        content: Text(
          message,
          style: AppStyles.medium16White,
        ),
        title: Text(title, style: AppStyles.medium16White),
        actions: actions,
      ),
    );
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
