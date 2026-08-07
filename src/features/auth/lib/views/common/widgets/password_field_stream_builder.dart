import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/password_bloc/password_bloc.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:text_field_builder/text_field_builder.dart';

class PasswordFieldStreamBuilder extends StatefulWidget {
  const PasswordFieldStreamBuilder(
      {super.key, this.labelText, this.textInputAction});

  final String? labelText;
  final TextInputAction? textInputAction;

  @override
  State<PasswordFieldStreamBuilder> createState() =>
      _PasswordFieldStreamBuilderState();
}

class _PasswordFieldStreamBuilderState
    extends State<PasswordFieldStreamBuilder> {
  bool _obscurePassword = true;

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    final PasswordBloc passwordBloc = context.read<PasswordBloc>();
    return StreamBuilder<String?>(
        stream: passwordBloc.passwordStream,
        builder: (BuildContext context, AsyncSnapshot<String?> snap) {
          return AppTextFormField(
            prefixIcon: Icons.lock,
            suffixIcon:
                _obscurePassword ? Icons.visibility_off : Icons.visibility,
            onTapSuffixIcon: _togglePasswordVisibility,
            obscureText: _obscurePassword,
            textController: passwordBloc.passwordFieldController,
            labelText: widget.labelText ?? AuthTxtConst.password,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: widget.textInputAction,
            errorMsg: snap.hasError ? snap.error.toString() : null,
            validator: passwordBloc.onChangedPassword,
            onChanged: passwordBloc.onChangedPassword,
          );
        });
  }
}
