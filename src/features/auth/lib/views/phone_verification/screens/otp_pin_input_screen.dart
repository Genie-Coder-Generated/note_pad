import 'package:auth/constants/auth_image_path.dart';
import 'package:auth/constants/auth_router_path_const.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/phone_verification/widgets/country_code_loader_phone_field.dart';
import 'package:auth/views/phone_verification/widgets/mobile_number_change_txt_button.dart';
import 'package:auth/views/phone_verification/widgets/otp_code_verify_btn.dart';
import 'package:auth/views/phone_verification/widgets/otp_pin_field.dart';
import 'package:auth/views/phone_verification/widgets/otp_resend_btn_timer.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:app_style/app_style.dart';

class OtpPinInputScreen extends StatelessWidget {
  final String? mobile;

  const OtpPinInputScreen({super.key, this.mobile});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (bool isPop) async {
        navigator.pushReplacementNamed(
            AuthRouterPathConst.mobileNumberInputPageRoute);
      },
      canPop: true,
      child: Scaffold(
        body: Center(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(height: 30),
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height / 3,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Image.asset(AuthImagePath.otpGifImagePath),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(AuthTxtConst.phoneNumberVerification,
                        style: AppTextStyles.titleMedium),
                  ),
                  if (mobile == null)
                    const Padding(
                      padding:
                          EdgeInsets.only(top: 18.0, left: 4.0, right: 4.0),
                      child: CountryCodeLoaderPhoneField(),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30.0, vertical: 8),
                      child: RichText(
                        text: TextSpan(
                            text: AuthTxtConst.enterTheCodeSentTo,
                            children: <InlineSpan>[
                              TextSpan(
                                  text: mobile,
                                  style: AppTextStyles.smallTitleGrey),
                            ],
                            style: AppTextStyles.smallTitleGrey
                                .copyWith(fontWeight: FontWeight.w300)),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  const SizedBox(height: 20),
                  const OtpPinField(),
                  const OtpResendBtnTimer(),
                  const OtpCodeVerifyBtn(),
                  const MobileNumberChangeTxtButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
