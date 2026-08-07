import 'package:auth/view_models/phone_verification_cubit/mobile_number_cubit/mobile_number_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:text_field_builder/text_field_builder.dart';


class PhoneStreamInputField extends StatelessWidget {
  const PhoneStreamInputField({super.key, this.countryCode});

  final String? countryCode;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      stream: context.read<MobileNumberCubit>().mobile,
      builder: (BuildContext context, AsyncSnapshot<String?> snap) {
        return AppPhoneField(
          initialCountryCode: countryCode,
          onChanged: (MobileNumberInfo num) => context
              .read<MobileNumberCubit>()
              .onChangedMobile(num.completeNumber),
          validator: context.read<MobileNumberCubit>().onChangedMobile,
          // onSaved: (MobileNumberInfo? num) =>
          //     signUpBloc.onChangedMobileSave(num?.completeNumber),
          errorMsg: snap.hasError ? snap.error.toString() : null,
        );
      },
    );
  }
}
