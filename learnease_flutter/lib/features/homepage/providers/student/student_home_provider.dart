import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../services/i_home_service.dart';
import 'student_home_state.dart';

/// Student home data via queryable server collections.
///
/// dey_chop provider convention: ValueNotifier + freezed state.
/// Query state (search/page/sort/filter) lives here, not in widgets —
/// pages only render and call the intent methods below.
class StudentHomeProvider extends SafeValueNotifier<StudentHomeState> {
  final IHomeService _service;

  StudentHomeProvider(this._service) : super(const StudentHomeState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<ClassSession> get sessions => value.sessions;
  List<TakeHome> get takeHomes => value.takeHomes;
  List<CourseSummary> get courses => value.courses;
  TakeHomeCounts? get takeHomeCounts => value.takeHomeCounts;
  bool get coursesHasMore => value.coursesHasMore;
  bool get takeHomesHasMore => value.takeHomesHasMore;
  bool get sessionsHasMore => value.sessionsHasMore;

  void _updateState(
    StudentHomeState Function(StudentHomeState) cb,
  ) => update(cb);

  // ── Queryable collections (server filters/sorts/pages) ───
  // Callers always state intent explicitly; null clears the filter.

  String courseSearch = '';
  int _coursesPage = 1;
  static const _coursesPageSize = 20;

  Future<void> setCourseSearch(String search) async {
    courseSearch = search;
    _coursesPage = 1;
    await _fetchCourses();
  }

  Future<void> _fetchCourses() async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final res = await _service.getStudentCourses(
        search: courseSearch.isEmpty ? null : courseSearch,
        pageNo: _coursesPage,
        pageSize: _coursesPageSize,
      );
      _updateState(
        (s) => s.copyWith(
          courses: _coursesPage == 1 ? res.items : [...s.courses, ...res.items],
          coursesHasMore: res.hasMore,
          loading: false,
        ),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> loadCourses({String? search}) async {
    if (search != null) courseSearch = search;
    _coursesPage = 1;
    await _fetchCourses();
  }

  Future<void> loadMoreCourses() async {
    if (!value.coursesHasMore || value.loading) return;
    _coursesPage += 1;
    await _fetchCourses();
  }

  TakeHomeStatus? takeHomeStatus;
  String takeHomeSearch = '';
  int _takeHomePage = 1;
  static const _takeHomePageSize = 20;

  Future<void> setTakeHomeQuery({
    TakeHomeStatus? status,
    String? search,
  }) async {
    takeHomeStatus = status;
    if (search != null) takeHomeSearch = search;
    _takeHomePage = 1;
    await _fetchTakeHomes();
  }

  Future<void> _fetchTakeHomes() async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final res = await _service.getStudentTakeHomes(
        status: takeHomeStatus?.name,
        search: takeHomeSearch.isEmpty ? null : takeHomeSearch,
        pageNo: _takeHomePage,
        pageSize: _takeHomePageSize,
      );
      _updateState(
        (s) => s.copyWith(
          takeHomes: _takeHomePage == 1
              ? res.items
              : [...s.takeHomes, ...res.items],
          takeHomeCounts: res.counts,
          takeHomesHasMore: res.hasMore,
          loading: false,
        ),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> loadTakeHomes({TakeHomeStatus? status, String? search}) async {
    takeHomeStatus = status;
    if (search != null) takeHomeSearch = search;
    _takeHomePage = 1;
    await _fetchTakeHomes();
  }

  Future<void> loadMoreTakeHomes() async {
    if (!value.takeHomesHasMore || value.loading) return;
    _takeHomePage += 1;
    await _fetchTakeHomes();
  }

  String? sessionStatus;
  String? sessionDay;
  int _sessionsPage = 1;
  static const _sessionsPageSize = 20;

  Future<void> querySessions({String? status, String? day}) async {
    sessionStatus = status;
    sessionDay = day;
    _sessionsPage = 1;
    await _fetchSessions();
  }

  Future<void> _fetchSessions() async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final res = await _service.getStudentSessions(
        status: sessionStatus,
        day: sessionDay,
        pageNo: _sessionsPage,
        pageSize: _sessionsPageSize,
      );
      _updateState(
        (s) => s.copyWith(
          sessions: _sessionsPage == 1
              ? res.items
              : [...s.sessions, ...res.items],
          sessionsHasMore: res.hasMore,
          loading: false,
        ),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> loadSessions({String? status, String? day}) async {
    sessionStatus = status;
    sessionDay = day;
    _sessionsPage = 1;
    await _fetchSessions();
  }

  Future<void> loadMoreSessions() async {
    if (!value.sessionsHasMore || value.loading) return;
    _sessionsPage += 1;
    await _fetchSessions();
  }
}
