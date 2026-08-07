import 'package:app_toast/app_toast.dart';

void showMessage(String? message) {
  if (message != null) {
    AppToast.showToast(msg: message);
  }
}
