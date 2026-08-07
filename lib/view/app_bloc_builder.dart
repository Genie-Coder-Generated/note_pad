import 'package:flutter/material.dart';
import 'package:language_translator/language_translator.dart';
import 'package:theme_setting/views/screens/app_theme_builder.dart';

class AppBlocBuilder extends StatelessWidget {
  const AppBlocBuilder({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      AppThemeBuilder(child: AppLanguageBuilder(child: child));
}
