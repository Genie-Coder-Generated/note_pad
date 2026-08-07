import 'package:flutter/material.dart';
import 'enum/theme_types.dart';

import 'themes/note_pad_minimal_light_theme.dart';
import 'package:theme/themes/note_pad_minimal_dark_theme.dart';

import 'themes/note_pad_focus_light_theme.dart';
import 'package:theme/themes/note_pad_focus_dark_theme.dart';

class CollectionTheme {
  ///Get collection theme
  static ThemeData getCollectionTheme(
      {ThemeTypes theme = ThemeTypes.notePadMinimalLight,
      String font = "Roboto"}) {
    switch (theme) {
      // notePadMinimal light
      case ThemeTypes.notePadMinimalLight:
        return notePadMinimalLightTheme(font: "Roboto");

      // notePadMinimal dark
      case ThemeTypes.notePadMinimalDark:
        return notePadMinimalDarkTheme(font: "Roboto");

      // notePadFocus light
      case ThemeTypes.notePadFocusLight:
        return notePadFocusLightTheme(font: "Roboto");

      // notePadFocus dark
      case ThemeTypes.notePadFocusDark:
        return notePadFocusDarkTheme(font: "Roboto");

      default:
        return notePadMinimalLightTheme(font: font);
    }
  }

  ///Singleton repository
  static final CollectionTheme _instance = CollectionTheme._internal();

  factory CollectionTheme() {
    return _instance;
  }

  CollectionTheme._internal();
}
