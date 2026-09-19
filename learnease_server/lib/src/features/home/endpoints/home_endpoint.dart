import 'package:get_it/get_it.dart';
import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/features/home/services/i_home_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Homepage placeholder endpoint (POC).
//
// PLACEHOLDER: delegates to [IHomeService] (registered via
// [ServerStartUpService]) so the canned stub data and the future
// persisted implementation are interchangeable.

/// Homepage data endpoint: thin delegation layer over [IHomeService].
class HomeEndpoint extends Endpoint {
  IHomeService get _service => GetIt.instance<IHomeService>();

  Future<List<ClassSession>> studentSessions(Session session) =>
      _service.studentSessions(session);

  Future<List<ClassSession>> tutorSessions(Session session) =>
      _service.tutorSessions(session);

  Future<List<TakeHome>> studentTakeHomes(Session session) =>
      _service.studentTakeHomes(session);

  Future<List<TakeHome>> tutorTakeHomes(Session session) =>
      _service.tutorTakeHomes(session);

  Future<Wallet> studentWallet(Session session) =>
      _service.studentWallet(session);

  Future<Wallet> tutorWallet(Session session) =>
      _service.tutorWallet(session);

  Future<CourseListResponse> getStudentCourses(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'subject',
    bool ascending = true,
  }) =>
      _service.getStudentCourses(session,
          search: search,
          pageNo: pageNo,
          pageSize: pageSize,
          orderBy: orderBy,
          ascending: ascending);

  Future<TakeHomeListResponse> getStudentTakeHomes(
    Session session, {
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'dueDate',
    bool ascending = true,
  }) =>
      _service.getStudentTakeHomes(session,
          status: status,
          search: search,
          pageNo: pageNo,
          pageSize: pageSize,
          orderBy: orderBy,
          ascending: ascending);

  Future<SessionListResponse> getStudentSessions(
    Session session, {
    String? status,
    String? day,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'scheduledAt',
    bool ascending = true,
  }) =>
      _service.getStudentSessions(session,
          status: status,
          day: day,
          search: search,
          pageNo: pageNo,
          pageSize: pageSize,
          orderBy: orderBy,
          ascending: ascending);

  Future<TutorStudentListResponse> getTutorStudents(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'name',
    bool ascending = true,
  }) =>
      _service.getTutorStudents(session,
          search: search,
          pageNo: pageNo,
          pageSize: pageSize,
          orderBy: orderBy,
          ascending: ascending);

  Future<TutorStudentListResponse> getAgentTutors(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'lastActiveAt',
    bool ascending = true,
  }) =>
      _service.getAgentTutors(session,
          search: search,
          pageNo: pageNo,
          pageSize: pageSize,
          orderBy: orderBy,
          ascending: ascending);
}
