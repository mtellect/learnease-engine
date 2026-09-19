/// Application bootstrap contract (dey_chop convention).
abstract class IStartUpService {
  Future<void> registerServices();
}
