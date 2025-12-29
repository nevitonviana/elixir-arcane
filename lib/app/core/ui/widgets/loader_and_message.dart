import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../themes/colors.dart';
import '../themes/text_styles.dart';

class LoaderAndMessage {
  LoaderAndMessage._();

  static void loaderShow(String message) {
    EasyLoading.show(status: message, maskType: EasyLoadingMaskType.black);
  }

  static void loaderHide() {
    EasyLoading.dismiss();
  }

  static void messageShow(String message) {
    EasyLoading.showSuccess(message);
  }

  static void messageError(String message) {
    EasyLoading.showError(message);
  }

  static void messageWarning(String message) {
    EasyLoading.showInfo(message);
  }

  static void messageInfo(String message) {
    EasyLoading.showInfo(message);
  }

  static void deleteConfirm({
    required String message,
    required BuildContext context,
    required VoidCallback onDelete,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Text(
            message,
            style: AppTextStyles.titleH2.copyWith(
              color: AppColors.secondaryColor,
            ),
          ),
          title: const Text("Tem certeza que deseja deletar?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text("Cancelar"),
            ),
            TextButton(
              onPressed: onDelete,
              style: TextButton.styleFrom(foregroundColor: Colors.green),
              child: const Text("Deletar"),
            ),
          ],
        );
      },
    );
  }
}
