import 'package:flutter_easyloading/flutter_easyloading.dart';

class LoaderAndMessage {
  LoaderAndMessage._();

  static void loaderShow( String message) {
    EasyLoading.show(
      status: message,
      maskType: EasyLoadingMaskType.black,
    );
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
}
