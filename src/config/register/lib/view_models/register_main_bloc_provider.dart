import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'register_common_bloc_provider.dart';
import 'package:reusable_editor/config/bloc_provider/register_reusable_editor_bloc_provider.dart';

import 'package:language_translator/language_translator.dart';

import 'package:auth/config/bloc_provider/register_auth_bloc_provider.dart';

import 'package:intro/config/bloc_provider/register_intro_bloc_provider.dart';

import 'package:theme_setting/theme_setting.dart';

import 'package:location_reader/location_reader.dart';

import 'package:bottom_navigation/bottom_navigation.dart';

import 'package:drawer/config/bloc_provider/register_drawer_bloc_provider.dart';

/// ----- Todo! add Features Import ------
import 'package:user/config/bloc_provider/register_user_bloc_provider.dart';
import 'package:note/config/bloc_provider/register_note_bloc_provider.dart';

class BlocProviderRegister extends StatefulWidget {
  const BlocProviderRegister({super.key, required this.child});

  final Widget child;

  @override
  State<BlocProviderRegister> createState() => _BlocProviderRegisterState();
}

class _BlocProviderRegisterState extends State<BlocProviderRegister> {
  // add all Bloc & Cubit init

  /// ---- Declare Variables -----

  // late Bloc _bloc;

  @override
  void initState() {
    super.initState();

    // --- Init -----

    // ---- Fields -----
    initReusableEditorBlocProvider();
    initLanguageSettingBlocProvider();

    // ---- Theme -----
    initThemeSettingBlocProvider();

    // ---- intro -----
    initIntroBlocProvider();

    //

    //  ----- Drawer ------
    initDrawerBlocProvider();

    /// ----- Common Features ------

    initAuthBlocProvider();

    initLocationBlocProvider();

    initBottomNavigationBlocProvider();

    initCommonBlocProvider();

    /// ----- Todo! add Features Init ------
  }

  @override
  void dispose() {
    super.dispose();

    //  ---- Dispose -----

    //  _bloc.close();

    /// ---- Fields -----
    disposeReusableEditorBlocProvider();
    disposeLanguageSettingBlocProvider();

    // ---- theme -----
    disposeThemeSettingBlocProvider();

    // ---- intro -----
    disposeIntroBlocProvider();

    // ---- Drawer -----
    disposeDrawerBlocProvider();

    /// ----- Common Features ------

    disposeAuthBlocProvider();

    disposeLocationBlocProvider();

    disposeBottomNavigationBlocProvider();

    disposeCommonBlocProvider();

    /// ----- Todo! add Features dispose ------
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ---- Fields ----
        ...reusableEditorBlocProviders,
        ...languageSettingBlocProviders,

        // ---- Theme -------
        ...themeSettingBlocProviders,

        // ----- Intro -----
        ...introBlocProviders,

        /// ----- Common Features ------

        ...locationBlocProviders,

        ...UserBlocProvider.providers,

        ...authBlocProviders,

        ...bottomNavigationBlocProviders,

        ...commonBlocProviders,

        // ---- Drawer ----
        ...drawerBlocProviders,

        /// ----- Todo! add Features Bloc ------
        ...NoteBlocProvider.providers,
      ],
      child: widget.child,
    );
  }
}
