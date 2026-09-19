import 'package:get_it/get_it.dart';

import '../../features/home/services/i_home_service.dart';
import '../../features/home/services/home_service.dart';

final getIt = GetIt.instance;

/// Application bootstrap (dey_chop convention): service registration,
/// each guarded so repeated calls are safe (hot restart, tests).
/// Call [initializeApp] once from `server.dart`.
class ServerStartUpService {
  ServerStartUpService._();
  static final ServerStartUpService instance = ServerStartUpService._();

  Future<void> registerServices() async {
    if (!getIt.isRegistered<IHomeService>()) {
      getIt.registerLazySingleton<IHomeService>(
        () => HomeService(),
      );
    }
  }
}
