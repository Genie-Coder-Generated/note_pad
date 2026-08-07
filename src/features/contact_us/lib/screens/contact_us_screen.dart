import 'package:app_info_smart_unit/screens/app_info_screen.dart';
import 'package:contact_us/constants/contact_us_txt_const.dart';
import 'package:flutter/material.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppInfoScreen(
      screenTitle: ContactUsTxtConst.contactUs,
      textAlign: TextAlign.center,
      descriptionList: [
        ContactUsTxtConst.ifYouHaveAnyQueriesContactUsByDroppingMsg
      ],
    );
  }
}
