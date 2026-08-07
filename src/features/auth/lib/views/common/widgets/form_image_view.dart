import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';

class FormImageView extends StatelessWidget {
  const FormImageView({super.key, required this.imgPath});

  final String imgPath;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuerySizeHelper.height(context);
    return Padding(
        padding: EdgeInsets.symmetric(vertical: height * 0.04),
        child: Image.asset(imgPath));
  }
}
