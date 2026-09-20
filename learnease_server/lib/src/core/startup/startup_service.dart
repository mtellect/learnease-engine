import 'package:get_it/get_it.dart';
import 'package:serverpod/serverpod.dart';

import 'package:learnease_server/src/core/startup/i_startup_service.dart';
import 'package:learnease_server/src/features/home/services/home_service.dart';
import 'package:learnease_server/src/features/home/services/i_home_service.dart';
import 'package:learnease_server/src/features/live/services/i_live_service.dart';
import 'package:learnease_server/src/features/live/services/live_service.dart';

final getIt = GetIt.instance;

/// Application bootstrap (dey_chop convention): service registration,
/// each guarded so repeated calls are safe (hot restart, tests).
class StartupService implements IStartUpService {
  StartupService._();
  static final StartupService instance = StartupService._();

  late Serverpod _pod;
  bool _initialized = false;

  @override
  Future<void> initialize(Serverpod pod) async {
    if (_initialized) return;
    _pod = pod;
    await registerRoutes();
    await registerFutureCalls();
    _initialized = true;
  }

  @override
  Future<void> register() async {
    await registerServices();
  }

  @override
  Future<void> registerServices() async {
    if (!getIt.isRegistered<IHomeService>()) {
      getIt.registerLazySingleton<IHomeService>(HomeService.new);
    }
    if (!getIt.isRegistered<ILiveService>()) {
      getIt.registerLazySingleton<ILiveService>(LiveService.new);
    }
  }

  @override
  Future<void> registerRoutes() async {
    // TODO: add routes when needed
  }

  @override
  Future<void> registerFutureCalls() async {
    // TODO: add future calls when needed
  }
}
