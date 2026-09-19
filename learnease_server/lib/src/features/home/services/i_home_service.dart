import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Homepage data service contract.
///
/// All queryable endpoints delegate to this abstraction so the POC
/// canned data and the future persisted implementation are interchangeable.
abstract class IHomeService {
  Future<List<ClassSession>> studentSessions(Session session);
  Future<List<ClassSession>> tutorSessions(Session session);
  Future<List<TakeHome>> studentTakeHomes(Session session);
  Future<List<TakeHome>> tutorTakeHomes(Session session);
  Future<Wallet> studentWallet(Session session);
  Future<Wallet> tutorWallet(Session session);

  /// Queryable student collections (server filters/sorts/pages).
  Future<CourseListResponse> getStudentCourses(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'subject',
    bool ascending = true,
  });
  Future<TakeHomeListResponse> getStudentTakeHomes(
    Session session, {
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'dueDate',
    bool ascending = true,
  });
  Future<SessionListResponse> getStudentSessions(
    Session session, {
    String? status,
    String? day,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'scheduledAt',
    bool ascending = true,
  });
  Future<TutorStudentListResponse> getTutorStudents(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'name',
    bool ascending = true,
  });
  Future<TutorStudentListResponse> getAgentTutors(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'lastActiveAt',
    bool ascending = true,
  });
}
