import 'package:intro/models/onboarding_content_model.dart';
import '../constants/intro_txt_const.dart';
import '../constants/intro_image_const.dart';

List<OnBoardingContentModel> onBoardingContents = [
  // Slide 1
  OnBoardingContentModel(
    title: IntroTxtConst.slide1Title,
    description: IntroTxtConst.slide1Dsc,
    image: IntroImageConst.slide1Img,
  ),

  // Slide 2
  OnBoardingContentModel(
    title: IntroTxtConst.slide2Title,
    description: IntroTxtConst.slide2Dsc,
    image: IntroImageConst.slide2Img,
  ),

  // Slide 3
  OnBoardingContentModel(
    title: IntroTxtConst.slide3Title,
    description: IntroTxtConst.slide3Dsc,
    image: IntroImageConst.slide3Img,
  ),

  // Slide 4
  OnBoardingContentModel(
    title: IntroTxtConst.slide4Title,
    description: IntroTxtConst.slide4Dsc,
    image: IntroImageConst.slide4Img,
  ),
];
