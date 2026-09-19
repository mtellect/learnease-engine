import 'package:learnease_client/learnease_client.dart';

/// Homepage data contract. Sprint 1 swaps canned endpoint for persisted.
abstract class IHomeService {
  Future<List<ClassSession>> studentSessions();
  Future<List<ClassSession>> tutorSessions();
  Future<List<TakeHome>> studentTakeHomes();
  Future<List<TakeHome>> tutorTakeHomes();
  Future<Wallet> studentWallet();
  Future<Wallet> tutorWallet();
}
