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

  @override
  Future<CourseListResponse> getStudentCourses({
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'subject',
    bool ascending = true,
  }) => _home.getStudentCourses(
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
    orderBy: orderBy,
    ascending: ascending,
  );

  @override
  Future<TakeHomeListResponse> getStudentTakeHomes({
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'dueDate',
    bool ascending = true,
  }) => _home.getStudentTakeHomes(
    status: status,
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
    orderBy: orderBy,
    ascending: ascending,
  );

  @override
  Future<SessionListResponse> getStudentSessions({
    String? status,
    String? day,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'scheduledAt',
    bool ascending = true,
  }) => _home.getStudentSessions(
    status: status,
    day: day,
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
    orderBy: orderBy,
    ascending: ascending,
  );

  @override
  Future<TutorStudentListResponse> getTutorStudents({
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'lastActiveAt',
    bool ascending = true,
  }) => _home.getTutorStudents(
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
    orderBy: orderBy,
    ascending: ascending,
  );

  @override
  Future<TutorStudentListResponse> getAgentTutors({
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'lastActiveAt',
    bool ascending = true,
  }) => _home.getAgentTutors(
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
    orderBy: orderBy,
    ascending: ascending,
  );
}
