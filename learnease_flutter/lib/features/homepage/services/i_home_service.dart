import 'package:learnease_client/learnease_client.dart';

/// Homepage data contract. Sprint 1 swaps canned endpoint for persisted.
abstract class IHomeService {
  Future<List<ClassSession>> studentSessions();
  Future<List<ClassSession>> tutorSessions();
  Future<List<TakeHome>> studentTakeHomes();
  Future<List<TakeHome>> tutorTakeHomes();
  Future<Wallet> studentWallet();
  Future<Wallet> tutorWallet();

  /// Queryable student collections (server filters/sorts/pages).
  Future<CourseListResponse> getStudentCourses({
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'subject',
    bool ascending = true,
  });
  Future<TakeHomeListResponse> getStudentTakeHomes({
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'dueDate',
    bool ascending = true,
  });
  Future<SessionListResponse> getStudentSessions({
    String? status,
    String? day,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'scheduledAt',
    bool ascending = true,
  });

  /// Queryable tutor-student / agent-tutor collections (server filters/sorts/pages).
  Future<TutorStudentListResponse> getTutorStudents({
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'lastActiveAt',
    bool ascending = true,
  });
  Future<TutorStudentListResponse> getAgentTutors({
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'lastActiveAt',
    bool ascending = true,
  });
}
