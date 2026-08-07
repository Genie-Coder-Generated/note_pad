import 'package:common_widget/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intro/view_models/slider_counter_cubit/slider_counter_cubit.dart';

import '../../../content/onboarding_content.dart';
import 'intro_slider_indicator.dart';

class SliderView extends StatelessWidget {
  const SliderView({super.key});

  @override
  Widget build(BuildContext context) {
    final int totalPage = onBoardingContents.length;
    return Expanded(
      child: PageView.builder(
          itemCount: totalPage,
          onPageChanged: context.read<SliderCounterCubit>().onPageChanged,
          scrollDirection: kIsWeb ? Axis.vertical : Axis.horizontal,
          itemBuilder: (_, i) {
            final String? title = onBoardingContents[i].title;
            final String? description = onBoardingContents[i].description;
            final String? image = onBoardingContents[i].image;

            return Column(
              children: [
                if (image != null) ImageView(imgPath: image),
                if (title != null) TitleView(title: title),
                if (description != null) DescriptionView(desc: description),
                IntroSliderIndicator(index: i),
              ],
            );
          }),
    );
  }
}
