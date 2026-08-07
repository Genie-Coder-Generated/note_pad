import 'package:auth/constants/auth_image_path.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/logout_cubit/logout_cubit.dart';
import 'package:auth/views/phone_verification/widgets/country_code_loader_phone_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_style/app_style.dart';
import 'package:app_float_button/app_floating_extended_btn.dart';


import '../widgets/otp_code_send_btn.dart';

class MobileNumberInputScreen extends StatelessWidget {
  const MobileNumberInputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: MediaQuery.sizeOf(context).height / 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset(AuthImagePath.verifyPhoneImagePath),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(AuthTxtConst.verifyPhoneNumber,
                      style: AppTextStyles.title),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    AuthTxtConst.enterPhoneNumberToReceiveOtpCode,
                    style: AppTextStyles.subtitle,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10.0),

                // mobile number input field
                const CountryCodeLoaderPhoneField(),

                // verify button
                const PhoneVerifyBtn(),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: MediaQuery.of(context).viewInsets.bottom > 0.0
          ? null
          : AppFloatingActionBtn(
              tag: 'logout_from_mobile_input_page',
              icon: Icons.exit_to_app,
              label: AuthTxtConst.logout,
              onPressed: () => context.read<LogoutCubit>().logout(),
            ),
    );
  }
}
