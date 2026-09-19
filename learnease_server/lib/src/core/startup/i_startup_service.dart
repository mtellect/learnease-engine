import 'package:serverpod/serverpod.dart';

abstract class IStartUpService {
  Future<void> register();
  Future<void> registerServices();
  Future<void> registerRoutes();
  Future<void> registerFutureCalls();
  Future<void> initialize(Serverpod pod);
}
