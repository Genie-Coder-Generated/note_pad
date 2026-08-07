import 'package:about_us/constants/about_us_txt_const.dart';
import 'package:app_info_smart_unit/screens/app_info_screen.dart';
import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppInfoScreen(
      screenTitle: AboutUsTxtConst.aboutUs,
      descriptionList: [
        AboutUsTxtConst.aboutUsDescriptions,
        AboutUsTxtConst.feedbackRequestDesc,
      ],
    );
  }
}
