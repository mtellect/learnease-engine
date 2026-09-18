import 'package:get_it/get_it.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/onboarding/providers/demo_wizard_provider.dart';
import 'package:learnease_flutter/features/onboarding/services/demo_service.dart';

import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'i_startup_service.dart';

final getIt = GetIt.instance;

/// Application bootstrap (dey_chop convention): network → services →
/// controllers, each guarded so repeated calls are safe (hot restart,
/// tests). Call [initializeApp] once from `main()`.
class StartUpService implements IStartUpService {
  StartUpService._();
  static final StartUpService instance = StartUpService._();

  @override
  Future<void> registerNetwork() async {
    if (!getIt.isRegistered<Client>()) {
      final serverUrl = await getServerUrl();
      final client = Client(serverUrl)
        ..connectivityMonitor = FlutterConnectivityMonitor();
      getIt.registerSingleton<Client>(client);
    }
  }

  @override
  Future<void> registerServices() async {
    if (!getIt.isRegistered<IDemoService>()) {
      getIt.registerLazySingleton<IDemoService>(
        () => DemoService(demo: getIt<Client>().demo),
      );
    }
  }

  @override
  Future<void> registerControllers() async {
    if (!getIt.isRegistered<DemoWizardProvider>()) {
      getIt.registerLazySingleton<DemoWizardProvider>(
        () => DemoWizardProvider(getIt<IDemoService>()),
      );
    }
  }

  @override
  Future<void> initializeApp() async {
    await registerNetwork();
    await registerServices();
    await registerControllers();
  }

  /// Test-only: clears all registrations between tests.
  Future<void> resetForTests() => getIt.reset();
}
