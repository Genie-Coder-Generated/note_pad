import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/confirm_password_bloc/confirm_password_bloc.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:text_field_builder/text_field_builder.dart';

class ConfirmPasswordFieldStreamBuilder extends StatefulWidget {
  const ConfirmPasswordFieldStreamBuilder({
    super.key,
    this.textInputAction = TextInputAction.done,
  });

  final TextInputAction? textInputAction;

  @override
  State<ConfirmPasswordFieldStreamBuilder> createState() =>
      _ConfirmPasswordFieldStreamBuilderState();
}

class _ConfirmPasswordFieldStreamBuilderState
    extends State<ConfirmPasswordFieldStreamBuilder> {
  // Local UI state for visibility management
  bool _obscureConfirmPassword = true;

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _obscureConfirmPassword = !_obscureConfirmPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ConfirmPasswordBloc confirmPasswordBloc = context
        .read<ConfirmPasswordBloc>();

    return StreamBuilder<String?>(
      stream: confirmPasswordBloc.confirmPasswordStream,
      builder: (BuildContext context, AsyncSnapshot<String?> snap) {
        return AppTextFormField(
          prefixIcon: Icons.lock,
          suffixIcon: _obscureConfirmPassword
              ? Icons.visibility_off
              : Icons.visibility,
          onTapSuffixIcon: _toggleConfirmPasswordVisibility,
          obscureText: _obscureConfirmPassword,
          textController: confirmPasswordBloc.confirmPasswordFieldController,
          labelText: AuthTxtConst.confirmPassword,
          keyboardType: TextInputType.visiblePassword,
          textInputAction: widget.textInputAction,
          validator: confirmPasswordBloc.onChangedConfirmPassword,
          errorMsg: snap.hasError ? snap.error.toString() : null,
          onChanged: confirmPasswordBloc.onChangedConfirmPassword,
        );
      },
    );
  }
}
