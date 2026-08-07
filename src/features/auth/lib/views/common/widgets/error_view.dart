import 'package:auth/constants/auth_txt_const.dart';
import 'package:flutter/material.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(message ?? AuthTxtConst.incorrectEmailOrPasswordError),
    );
  }
}
