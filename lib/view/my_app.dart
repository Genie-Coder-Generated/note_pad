import 'package:flutter/material.dart';
import 'package:register/view_models/register_main_bloc_provider.dart';

import 'app_bloc_builder.dart';
import 'my_material_app.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const BlocProviderRegister(
      child: AppBlocBuilder(child: MyMaterialApp()),
    );
  }
}
