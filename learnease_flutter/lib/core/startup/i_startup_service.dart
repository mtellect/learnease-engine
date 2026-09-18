/// Application bootstrap contract (dey_chop convention).
abstract class IStartUpService {
  Future<void> registerRoutes();
  Future<void> registerNetwork();
  Future<void> registerServices();
  Future<void> registerControllers();
  Future<void> initializeApp();
}
