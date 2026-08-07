import 'package:flutter/material.dart';
import 'package:intro/content/onboarding_content.dart';
import 'package:intro/views/widgets/indicator/rectangular_indicator.dart';
import 'package:app_style/app_style.dart';

class IntroSliderIndicator extends StatelessWidget {
  const IntroSliderIndicator({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuerySizeHelper.height(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.02),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          onBoardingContents.length,
          (listIndex) =>
              RectangularIndicator(index: index, listIndex: listIndex),
        ),
      ),
    );
  }
}
