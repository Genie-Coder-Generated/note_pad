import 'package:flutter/material.dart';
import 'package:theme/enum/theme_types.dart';

import 'enum/dark_option.dart';
import 'models/theme_model.dart';
import 'theme_collection.dart';

class AppTheme {
  ///Optional Color
  static Color blueColor = const Color.fromRGBO(93, 173, 226, 1);
  static Color pinkColor = const Color.fromRGBO(165, 105, 189, 1);
  static Color greenColor = const Color.fromRGBO(88, 214, 141, 1);
  static Color yellowColor = const Color.fromRGBO(253, 198, 10, 1);
  static Color kashmirColor = const Color.fromRGBO(93, 109, 126, 1);

  ///Default font
  static String currentFont = "Roboto";

  ///List Font support
  static List<String> fontSupport = [
    "Roboto",
    "Roboto",
  ];

  ///Dark Theme option
  static DarkOption darkThemeOption = DarkOption.dynamic;

  ///Default  Theme
  static ThemeModel currentTheme = ThemeModel.fromJson(<String, dynamic>{
    "name": "NotePad Minimal",
    "color": const Color(0xff2196f3),
    "light": ThemeTypes.notePadMinimalLight,
    "dark": ThemeTypes.notePadMinimalDark,
  });

  ///List Theme Support in Application
  static List themeSupport = [
    {
      "name": "note_pad_minimal",
      "color": const Color(0xff2196f3),
      "light": ThemeTypes.notePadMinimalLight,
      "dark": ThemeTypes.notePadMinimalDark,
    },
    {
      "name": "note_pad_focus",
      "color": const Color(0xff90caf9),
      "light": ThemeTypes.notePadFocusLight,
      "dark": ThemeTypes.notePadFocusDark,
    },
  ].map((item) => ThemeModel.fromJson(item)).toList();

  static ThemeData lightTheme = CollectionTheme.getCollectionTheme(
    theme: currentTheme.lightTheme,
  );

  static ThemeData darkTheme = CollectionTheme.getCollectionTheme(
    theme: currentTheme.darkTheme,
  );

  ///Singleton repository
  static final AppTheme _instance = AppTheme._internal();

  factory AppTheme() {
    return _instance;
  }

  AppTheme._internal();
}
