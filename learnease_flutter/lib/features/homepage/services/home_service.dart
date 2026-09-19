import 'package:learnease_client/learnease_client.dart';

import 'i_home_service.dart';

export 'i_home_service.dart';

/// Homepage backend: thin wrapper over the generated home endpoint.
class HomeService implements IHomeService {
  final EndpointHome _home;

  HomeService({required this._home});

  @override
  Future<List<ClassSession>> studentSessions() => _home.studentSessions();

  @override
  Future<List<ClassSession>> tutorSessions() => _home.tutorSessions();

  @override
  Future<List<TakeHome>> studentTakeHomes() => _home.studentTakeHomes();

  @override
  Future<List<TakeHome>> tutorTakeHomes() => _home.tutorTakeHomes();

  @override
  Future<Wallet> studentWallet() => _home.studentWallet();

  @override
  Future<Wallet> tutorWallet() => _home.tutorWallet();
}
