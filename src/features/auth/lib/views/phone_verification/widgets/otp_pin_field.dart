import 'package:auth/view_models/phone_verification_cubit/otp_code_input_cubit/otp_code_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:text_field_builder/text_field_builder.dart';

class OtpPinField extends StatelessWidget {
  const OtpPinField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      child: PinCodeField(
        onChanged: context.read<OtpCodeCubit>().onChangedOtpCode,
      ),
    );
  }
}
