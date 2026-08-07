import 'package:submission_state/submission_state.dart';
import 'package:app_toast/app_toast.dart';

bool checkFormSubmissionReport(
    {required FormSubmissionState formStatus, String? successTxt}) {
  if (formStatus is SubmissionFailed) {
    AppToast.showToast(msg: formStatus.message.toString());
    return false;
  } else if (formStatus is SubmissionSuccess) {
    if (successTxt != null) {
      AppToast.showToast(msg: successTxt);
    }
    return true;
  }

  return false;
}
