import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';

class TitleView extends StatelessWidget {
  const TitleView({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuerySizeHelper.height(context);
    return Padding(
      padding: EdgeInsets.only(top: height * 0.02),
      child: Text(title, style: AppTextStyles.titleMedium
          // style: AppTextStyles.titleMedium
          // style: GoogleUbuntuFontsTextStyles.fontsBold20
          ),
    );
  }
}
