import 'package:common_widget/views/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';

import '../widgets/get_started_button.dart';
import '../widgets/slider/slider_view.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuerySizeHelper.height(context);
    double width = MediaQuerySizeHelper.width(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
              top: height * 0.08,
              bottom: height * 0.04,
              left: width * 0.05,
              right: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppLogo(),
              SliderView(),
              GetStartedButton(),
            ],
          ),
        ),
      ),
    );
  }
}
