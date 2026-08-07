import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';

class DescriptionView extends StatelessWidget {
  const DescriptionView(
      {super.key, required this.desc, this.textAlign = TextAlign.center});

  final String desc;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuerySizeHelper.height(context);
    return Padding(
      padding: EdgeInsets.only(top: height * 0.02, bottom: height * 0.02),
      child: Text(desc,
          // style: GoogleUbuntuFontsTextStyles.fontsGrey16,
          style: AppTextStyles.grey16,
          textAlign: textAlign),
    );
  }
}
