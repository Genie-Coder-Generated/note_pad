import 'package:flutter/foundation.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:register/dependency_injection/get_it_di_register.dart';

Future<void> nuclearResetDI() async {
  try {
    debugPrint('nuclearResetDI | Starting full DI wipe...');

    // 1. Completely clear out GetIt and trigger all onDispose hooks
    await sl.reset();

    debugPrint(
      'nuclearResetDI | GetIt wiped successfully. Re-registering dependencies...',
    );

    // 2. Run your existing setup function to register everything completely fresh
    await registerGetItDI();

    debugPrint('nuclearResetDI | All services successfully re-registered.');
  } catch (e, stackTrace) {
    debugPrint(
      'nuclearResetDI | Error during DI reset: $e \nStack trace: $stackTrace',
    );
  }
}
