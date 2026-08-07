import 'view/my_app.dart';
import 'package:flutter/material.dart';
// import 'package:register/register.dart';

import 'package:register/utils/register_services.dart';


Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await registerServices();
    runApp(const MyApp());
  } catch (e, stackTrace) {
    debugPrint('main | error: $e \nstack trace: $stackTrace');
  }
}

