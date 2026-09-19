import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Homepage placeholder endpoint (POC).
//
// PLACEHOLDER: every method returns canned stub data mirroring the app's
// former MockData so the student/tutor home tabs are clickable end-to-end
// with zero backend. Persisted logic replaces these bodies WITHOUT changing
// the signatures.

/// Homepage data: sessions, take-homes and wallets per role.
class HomeEndpoint extends Endpoint {
  Future<List<ClassSession>> studentSessions(Session session) async {
    final now = DateTime.now();
    return [
      ClassSession(
        id: 'sess-001',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Adaeze',
        scheduledAt: now.add(const Duration(hours: 2)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-002',
        subject: 'English',
        tutorName: 'David',
        studentName: 'Adaeze',
        scheduledAt: now.add(const Duration(days: 1, hours: 3)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-003',
        subject: 'Science',
        tutorName: 'Jane',
        studentName: 'Adaeze',
        scheduledAt: now.subtract(const Duration(days: 2)),
        durationMinutes: 30,
        status: SessionStatus.completed,
        recordingUrl: 'https://example.com/recording/sess-003',
      ),
      ClassSession(
        id: 'sess-004',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Adaeze',
        scheduledAt: now.subtract(const Duration(minutes: 5)),
        durationMinutes: 30,
        status: SessionStatus.live,
      ),
      ClassSession(
        id: 'sess-005',
        subject: 'English',
        tutorName: 'David',
        studentName: 'Adaeze',
        scheduledAt: now.add(const Duration(hours: 4)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
    ];
  }

  Future<List<ClassSession>> tutorSessions(Session session) async {
    final now = DateTime.now();
    return [
      ClassSession(
        id: 'sess-010',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Chidi',
        scheduledAt: now.add(const Duration(hours: 1)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-011',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Amara',
        scheduledAt: now.add(const Duration(hours: 4)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-012',
        subject: 'Science',
        tutorName: 'Jane',
        studentName: 'Emeka',
        scheduledAt: now.subtract(const Duration(days: 1)),
        durationMinutes: 30,
        status: SessionStatus.completed,
      ),
      ClassSession(
        id: 'sess-013',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Chidi',
        scheduledAt: now.subtract(const Duration(minutes: 5)),
        durationMinutes: 30,
        status: SessionStatus.live,
      ),
    ];
  }

  Future<List<TakeHome>> studentTakeHomes(Session session) async {
    final now = DateTime.now();
    return [
      TakeHome(
        id: 'th-001',
        sessionId: 'sess-003',
        subject: 'Science',
        title: 'Photosynthesis Worksheet',
        description: 'Complete questions 1-10 on the worksheet',
        dueDate: now.add(const Duration(days: 3)),
        type: TakeHomeType.objective,
        status: TakeHomeStatus.pending,
      ),
      TakeHome(
        id: 'th-002',
        sessionId: 'sess-001',
        subject: 'Mathematics',
        title: 'Fractions Practice',
        description: 'Solve the fraction problems on page 5',
        dueDate: now.add(const Duration(days: 5)),
        type: TakeHomeType.theory,
        status: TakeHomeStatus.submitted,
      ),
      TakeHome(
        id: 'th-003',
        sessionId: 'sess-003',
        subject: 'Science',
        title: 'Ecosystem Quiz',
        description: 'Multiple-choice quiz on ecosystems',
        dueDate: now.subtract(const Duration(days: 1)),
        type: TakeHomeType.objective,
        status: TakeHomeStatus.graded,
        feedback: 'Great work — review question 4 on food webs.',
        grade: 85,
      ),
      TakeHome(
        id: 'th-004',
        sessionId: 'sess-002',
        subject: 'English',
        title: 'Essay Draft',
        description: 'First draft of the persuasive essay',
        dueDate: now.subtract(const Duration(days: 1)),
        type: TakeHomeType.theory,
        status: TakeHomeStatus.late,
      ),
    ];
  }

  Future<List<TakeHome>> tutorTakeHomes(Session session) async {
    final now = DateTime.now();
    return [
      TakeHome(
        id: 'th-010',
        sessionId: 'sess-012',
        subject: 'Science',
        title: 'Ecosystem Quiz',
        description: "Grade Chidi's ecosystem quiz submission",
        dueDate: now.subtract(const Duration(hours: 6)),
        type: TakeHomeType.objective,
        status: TakeHomeStatus.submitted,
      ),
      TakeHome(
        id: 'th-011',
        sessionId: 'sess-011',
        subject: 'Mathematics',
        title: 'Algebra Homework',
        description: "Grade Amara's algebra homework",
        dueDate: now.add(const Duration(days: 1)),
        type: TakeHomeType.theory,
        status: TakeHomeStatus.pending,
      ),
    ];
  }

  Future<Wallet> studentWallet(Session session) async {
    final now = DateTime.now();
    return Wallet(
      balance: 25000.0,
      recentTransactions: [
        WalletTransaction(
          id: 'txn-001',
          description: 'Wallet top-up',
          amount: 50000.0,
          type: TransactionType.credit,
          date: now.subtract(const Duration(days: 7)),
        ),
        WalletTransaction(
          id: 'txn-002',
          description: 'Mathematics cycle (4 sessions)',
          amount: -12000.0,
          type: TransactionType.debit,
          date: now.subtract(const Duration(days: 5)),
        ),
        WalletTransaction(
          id: 'txn-003',
          description: 'English cycle (4 sessions)',
          amount: -12000.0,
          type: TransactionType.debit,
          date: now.subtract(const Duration(days: 3)),
        ),
      ],
    );
  }

  Future<Wallet> tutorWallet(Session session) async {
    final now = DateTime.now();
    return Wallet(
      balance: 45000.0,
      recentTransactions: [
        WalletTransaction(
          id: 'txn-010',
          description: 'Session with Chidi (Maths)',
          amount: 3000.0,
          type: TransactionType.credit,
          date: now.subtract(const Duration(days: 1)),
        ),
        WalletTransaction(
          id: 'txn-011',
          description: 'Session with Amara (Maths)',
          amount: 3000.0,
          type: TransactionType.credit,
          date: now.subtract(const Duration(days: 2)),
        ),
        WalletTransaction(
          id: 'txn-012',
          description: 'Withdrawal to bank',
          amount: -20000.0,
          type: TransactionType.debit,
          date: now.subtract(const Duration(days: 3)),
        ),
      ],
    );
  }

  /// Queryable student courses (replaces client-side _coursesOf).
  ///
  /// Canned POC: groups the stub sessions server-side, then applies
  /// search/sort/page over the derived summaries.
  Future<CourseListResponse> getStudentCourses(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'subject',
    bool ascending = true,
  }) async {
    final sessions = await studentSessions(session);

    final totals = <String, int>{};
    final completed = <String, int>{};
    final tutorOf = <String, String>{};
    for (final s in sessions) {
      totals[s.subject] = (totals[s.subject] ?? 0) + 1;
      tutorOf[s.subject] = s.tutorName;
      if (s.status == SessionStatus.completed) {
        completed[s.subject] = (completed[s.subject] ?? 0) + 1;
      }
    }
    var summaries = totals.entries.map((e) {
      final done = completed[e.key] ?? 0;
      return CourseSummary(
        subject: e.key,
        tutorName: tutorOf[e.key] ?? '',
        totalSessions: e.value,
        completedSessions: done,
        progress: e.value > 0 ? done / e.value : 0.0,
      );
    }).toList();

    if (search != null && search.trim().isNotEmpty) {
      final q = search.trim().toLowerCase();
      summaries = summaries
          .where(
            (c) =>
                c.subject.toLowerCase().contains(q) ||
                c.tutorName.toLowerCase().contains(q),
          )
          .toList();
    }

    int compare(CourseSummary a, CourseSummary b) {
      switch (orderBy) {
        case 'tutorName':
          return a.tutorName.compareTo(b.tutorName);
        case 'progress':
          return a.progress.compareTo(b.progress);
        case 'totalSessions':
          return a.totalSessions.compareTo(b.totalSessions);
        case 'subject':
        default:
          return a.subject.compareTo(b.subject);
      }
    }

    summaries.sort(compare);
    if (!ascending) summaries = summaries.reversed.toList();

    final safePage = pageNo < 1 ? 1 : pageNo;
    final safeSize = pageSize < 1 ? 20 : pageSize;
    final start = (safePage - 1) * safeSize;
    final end = (start + safeSize).clamp(0, summaries.length);
    final items = start >= summaries.length
        ? <CourseSummary>[]
        : summaries.sublist(start, end);

    return CourseListResponse(
      items: items,
      pageNo: safePage,
      pageSize: safeSize,
      total: summaries.length,
      hasMore: end < summaries.length,
    );
  }

  /// Queryable student take-homes incl. chip counts (replaces
  /// _filteredHomework/_countFor/_bucketFor/openCount).
  ///
  /// Counts are computed over the FULL set (pre-filter) so chips stay
  /// correct regardless of the active status tab.
  Future<TakeHomeListResponse> getStudentTakeHomes(
    Session session, {
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'dueDate',
    bool ascending = true,
  }) async {
    final all = await studentTakeHomes(session);

    int countOf(String name) => all.where((t) => t.status.name == name).length;
    final counts = TakeHomeCounts(
      total: all.length,
      pending: countOf('pending'),
      submitted: countOf('submitted'),
      graded: countOf('graded'),
      late: countOf('late'),
      openCount: countOf('pending') + countOf('late'),
    );

    var filtered = all.toList();
    if (status != null && status.trim().isNotEmpty) {
      filtered = filtered.where((t) => t.status.name == status.trim()).toList();
    }
    if (search != null && search.trim().isNotEmpty) {
      final q = search.trim().toLowerCase();
      filtered = filtered
          .where(
            (t) =>
                t.title.toLowerCase().contains(q) ||
                t.subject.toLowerCase().contains(q),
          )
          .toList();
    }

    int compare(TakeHome a, TakeHome b) {
      switch (orderBy) {
        case 'subject':
          return a.subject.compareTo(b.subject);
        case 'title':
          return a.title.compareTo(b.title);
        case 'status':
          return a.status.name.compareTo(b.status.name);
        case 'dueDate':
        default:
          return a.dueDate.compareTo(b.dueDate);
      }
    }

    filtered.sort(compare);
    if (!ascending) filtered = filtered.reversed.toList();

    final safePage = pageNo < 1 ? 1 : pageNo;
    final safeSize = pageSize < 1 ? 20 : pageSize;
    final start = (safePage - 1) * safeSize;
    final end = (start + safeSize).clamp(0, filtered.length);
    final items = start >= filtered.length
        ? <TakeHome>[]
        : filtered.sublist(start, end);

    return TakeHomeListResponse(
      items: items,
      pageNo: safePage,
      pageSize: safeSize,
      total: filtered.length,
      hasMore: end < filtered.length,
      counts: counts,
    );
  }

  /// Queryable tutor students incl. search/filter/pagination (replaces
  /// tutor static _allStudents list).
  Future<TutorStudentListResponse> getTutorStudents(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'name',
    bool ascending = true,
  }) async {
    final all = <TutorStudent>[
      TutorStudent(
        name: 'Alice Johnson',
        subjects: ['Mathematics', 'Physics'],
        lastActiveAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      TutorStudent(
        name: 'Bob Martinez',
        subjects: ['Chemistry'],
        lastActiveAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      TutorStudent(
        name: 'Carol Chen',
        subjects: ['English Literature', 'History'],
        lastActiveAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      TutorStudent(
        name: 'David Kim',
        subjects: ['Biology'],
        lastActiveAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];

    List<TutorStudent> filtered = search != null && search.trim().isNotEmpty
        ? all.where((t) => t.name.toLowerCase().contains(search.trim().toLowerCase()) ||
            t.subjects.any((s) => s.toLowerCase().contains(search.trim().toLowerCase()))).toList()
        : all;

    compare(TutorStudent a, TutorStudent b) {
      switch (orderBy) {
        case 'name':
          return a.name.compareTo(b.name);
        case 'lastActiveAt':
        default:
          return a.lastActiveAt.compareTo(b.lastActiveAt);
      }
    }

    filtered.sort(compare);
    if (!ascending) filtered = filtered.reversed.toList();

    final safePage = pageNo < 1 ? 1 : pageNo;
    final safeSize = pageSize < 1 ? 20 : pageSize;
    final start = (safePage - 1) * safeSize;
    final end = (start + safeSize).clamp(0, filtered.length);
    final items = start >= filtered.length
        ? <TutorStudent>[]
        : filtered.sublist(start, end);

    return TutorStudentListResponse(
      items: items,
      pageNo: safePage,
      pageSize: safeSize,
      total: filtered.length,
      hasMore: end < filtered.length,
    );
  }

  /// Queryable agent tutors incl. search/filter/pagination (replaces
  /// agent static _allTutors list).
  Future<TutorStudentListResponse> getAgentTutors(
    Session session, {
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'lastActiveAt',
    bool ascending = true,
  }) async {
    final now = DateTime.now();
    final all = <TutorStudent>[
      TutorStudent(
        name: 'Dr. Oluwaseun Adekunle',
        subjects: ['Mathematics', 'Further Math'],
        lastActiveAt: now.subtract(const Duration(hours: 1)),
      ),
      TutorStudent(
        name: 'Mrs. Ngozi Obi',
        subjects: ['English Language', 'Literature'],
        lastActiveAt: now.subtract(const Duration(days: 1)),
      ),
      TutorStudent(
        name: 'Mr. Tunde Bakare',
        subjects: ['Physics', 'Chemistry'],
        lastActiveAt: now.subtract(const Duration(days: 3)),
      ),
      TutorStudent(
        name: 'Dr. Amina Danjuma',
        subjects: ['Biology', 'Health Science'],
        lastActiveAt: now.subtract(const Duration(days: 5)),
      ),
    ];

    List<TutorStudent> filtered = search != null && search.trim().isNotEmpty
        ? all.where((t) => t.name.toLowerCase().contains(search.trim().toLowerCase()) ||
            t.subjects.any((s) => s.toLowerCase().contains(search.trim().toLowerCase()))).toList()
        : all;

    compare(TutorStudent a, TutorStudent b) {
      switch (orderBy) {
        case 'name':
          return a.name.compareTo(b.name);
        case 'lastActiveAt':
        default:
          return a.lastActiveAt.compareTo(b.lastActiveAt);
      }
    }

    filtered.sort(compare);
    if (!ascending) filtered = filtered.reversed.toList();

    final safePage = pageNo < 1 ? 1 : pageNo;
    final safeSize = pageSize < 1 ? 20 : pageSize;
    final start = (safePage - 1) * safeSize;
    final end = (start + safeSize).clamp(0, filtered.length);
    final items = start >= filtered.length
        ? <TutorStudent>[]
        : filtered.sublist(start, end);

    return TutorStudentListResponse(
      items: items,
      pageNo: safePage,
      pageSize: safeSize,
      total: filtered.length,
      hasMore: end < filtered.length,
    );
  }
  /// slicing). Supports status filter + optional day window (yyyy-MM-dd).
  Future<SessionListResponse> getStudentSessions(
    Session session, {
    String? status,
    String? day,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'scheduledAt',
    bool ascending = true,
  }) async {
    final all = await studentSessions(session);

    var filtered = all.toList();
    if (status != null && status.trim().isNotEmpty) {
      filtered = filtered.where((s) => s.status.name == status.trim()).toList();
    }
    if (day != null && day.trim().isNotEmpty) {
      final parts = day.trim().split('-');
      if (parts.length == 3) {
        final y = int.tryParse(parts[0]);
        final m = int.tryParse(parts[1]);
        final d = int.tryParse(parts[2]);
        if (y != null && m != null && d != null) {
          filtered = filtered
              .where(
                (s) =>
                    s.scheduledAt.year == y &&
                    s.scheduledAt.month == m &&
                    s.scheduledAt.day == d,
              )
              .toList();
        }
      }
    }
    if (search != null && search.trim().isNotEmpty) {
      final q = search.trim().toLowerCase();
      filtered = filtered
          .where(
            (s) =>
                s.subject.toLowerCase().contains(q) ||
                s.tutorName.toLowerCase().contains(q),
          )
          .toList();
    }

    int compare(ClassSession a, ClassSession b) {
      switch (orderBy) {
        case 'subject':
          return a.subject.compareTo(b.subject);
        case 'status':
          return a.status.name.compareTo(b.status.name);
        case 'scheduledAt':
        default:
          return a.scheduledAt.compareTo(b.scheduledAt);
      }
    }

    filtered.sort(compare);
    if (!ascending) filtered = filtered.reversed.toList();

    final safePage = pageNo < 1 ? 1 : pageNo;
    final safeSize = pageSize < 1 ? 20 : pageSize;
    final start = (safePage - 1) * safeSize;
    final end = (start + safeSize).clamp(0, filtered.length);
    final items = start >= filtered.length
        ? <ClassSession>[]
        : filtered.sublist(start, end);

    return SessionListResponse(
      items: items,
      pageNo: safePage,
      pageSize: safeSize,
      total: filtered.length,
      hasMore: end < filtered.length,
    );
  }
}
