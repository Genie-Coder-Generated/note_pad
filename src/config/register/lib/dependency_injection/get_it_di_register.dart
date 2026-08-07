import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:reusable_editor/config/dependency_injection/register_input_fields_get_it_di.dart';
import 'package:register/dependency_injection/register_common_service_get_it_di.dart';
import 'package:language_translator/language_translator.dart';
import 'package:user/config/dependency_injection/register_user_get_it_di.dart';

import 'package:firestore_db_impl/config/dependency_injection/register_fire_store_data_source_service_get_it_di.dart';
import 'package:image_uploader/image_uploader.dart';

import 'package:auth/config/dependency_injection/register_auth_get_it_di.dart';

import 'package:intro/config/dependency_injection/register_intro_get_it_di.dart';

import 'package:location_reader/config/di/register_location_service_get_it_di.dart';

import 'package:theme_setting/config/dependency_injection/theme_setting_get_it_register.dart';

import 'package:drawer/config/dependency_injection/register_drawer_get_it_di.dart';

import 'package:bottom_navigation/bottom_navigation.dart';

/// ----- Todo! add Features Import ------

import 'package:note/config/dependency_injection/register_note_get_it_di.dart';

Future<void> registerGetItDI() async {
  try {
    debugPrint('registerGetItDI | registered');

    /// Rules:
    /// regLazy
    /// Todo! Service & Repo: sl.registerLazySingleton<IClass>(() => ClassImpl(sl()));
    // Todo! Usecase: sl.registerLazySingleton<UseCaseName>(() => UseCaseName(sl()));

    /// regFact
    /// Todo! Bloc & Cubit: sl.registerFactory(() => BlocClass());

    /// Services

    /// Repositories

    /// Use Cases

    /// View Models
    ///
    /// ---------------- Init -----------------
    /// ---------------- Set Data Source Type ----------------

    registerFireStoreDataSourceServiceGetItDI();

    /// -----------------Image / File ------------------
    fileRegisterGetItDIFireStorageDataSource();

    /// ----------------- Auth Features ------------------

    registerUserGetItDI();

    registerAuthGetItDI();

    /// ----------------- Common Features ------------------
    languageSettingGetItRegister();

    /// ----------------- Theme Setting --------------
    themeSettingGetItRegister();

    // /// ----------------- Intro --------------
    registerIntroGetItDi();

    /// -----------------Drawer------------------
    registerDrawerGetItDI();

    /// ----------------- ViewModels ------------------
    registerCommonServiceGetItDI();
    registerInputFieldsGetItDI();

    registerLocationServiceGetItDi();

    registerBottomNavigationGetItDI();

    /// ----- Todo! add Features GetIt DI ------

    registerNoteGetItDI();

    // registerProfileGetItDI();
  } catch (e) {
    debugPrint('registerGetItDI | error: $e');
  }
}
