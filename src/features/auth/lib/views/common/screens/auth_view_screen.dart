import 'package:auth/views/common/widgets/form_image_view.dart';
import 'package:common_widget/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

/// This is for all Auth type screen like: Auth Form Screen & it's Success Message
class AuthViewScreen extends StatelessWidget {
  const AuthViewScreen({
    super.key,
    required this.title,
    required this.desc,
    required this.imgPath,
    this.txtBtnTxt,
    this.txtBtnTitle,
    this.onPressedBackRouterBtn,
    required this.middleChild,
    this.floatingActionButton,
  });

  final String title;
  final String desc;
  final String imgPath;
  final Widget middleChild;
  final String? txtBtnTxt;
  final String? txtBtnTitle;
  final VoidCallback? onPressedBackRouterBtn;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuerySizeHelper.height(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          reverse: true,
          child: Padding(
            padding:
                EdgeInsets.symmetric(vertical: height * 0.08, horizontal: 16.0),
            // padding: PaddingConstants.appScreenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TitleView(title: title),
                DescriptionView(desc: desc),
                FormImageView(imgPath: imgPath),

                /// input form widget or Middle Child View
                middleChild,

                if (txtBtnTitle != null)
                  AppTxtBtn(
                    title: txtBtnTxt,
                    btnText: txtBtnTitle,
                    onPressed: onPressedBackRouterBtn,
                  ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}
