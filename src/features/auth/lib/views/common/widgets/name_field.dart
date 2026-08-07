import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/name_bloc/name_bloc.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:text_field_builder/text_field_builder.dart';

class NameFieldStreamBuilder extends StatelessWidget {
  const NameFieldStreamBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final NameBloc nameBloc = context.read<NameBloc>();
    return StreamBuilder<String?>(
      stream: nameBloc.nameStream,
      builder: (BuildContext context, AsyncSnapshot<String?> snap) {
        return AppTextFormField(
          textController: nameBloc.nameFieldController,
          labelText: AuthTxtConst.yourName,
          prefixIcon: Icons.person,
          keyboardType: TextInputType.name,
          errorMsg: snap.hasError ? snap.error.toString() : null,
          validator: nameBloc.onChangedName,
          onChanged: nameBloc.onChangedName,
          // filled: true,
          // borderRadius: TextFieldBorderRadius.fullRadius,
          // isUnderLine: true,
          // border: InputBorder.none,
        );
      },
    );
  }
}
