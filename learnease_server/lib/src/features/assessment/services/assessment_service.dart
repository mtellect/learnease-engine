import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/features/enrollment/services/i_enrollment_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_assessment_service.dart';

/// Learning & assessment service (POC ch.7): canned, in-memory data so the
/// take-home and progress journeys are clickable end-to-end.
///
/// Persisted logic replaces these bodies WITHOUT changing the signatures.
class AssessmentService implements IAssessmentService {
  AssessmentService(this._enrollment);

  final IEnrollmentService _enrollment;

  static const _correctAnswers = [1, 0, 2, 1, 0];
  int _seq = 300;

  /// Per-session take-homes assigned during class (mock store, ch.8.1).
  final Map<String, List<TakeHome>> _sessionTakeHomes = {};

  String _nextId(String prefix) => '$prefix-${++_seq}';

  TakeHome _takeHome(String id) => TakeHome(
    id: id,
    sessionId: 'sess-003',
    subject: 'Mathematics',
    title: 'Fractions practice',
    description: '5 quick objective questions on fractions.',
    dueDate: DateTime.now().add(const Duration(days: 1)),
    type: TakeHomeType.objective,
    status: TakeHomeStatus.pending,
  );

  List<TakeHomeQuestion> _questions() => [
    TakeHomeQuestion(
      id: 'q1',
      prompt: 'What is 1/2 + 1/4?',
      options: ['1/6', '3/4', '2/6', '1/8'],
    ),
    TakeHomeQuestion(
      id: 'q2',
      prompt: 'Which fraction is equivalent to 0.5?',
      options: ['1/5', '1/4', '2/5', '1/2'],
    ),
    TakeHomeQuestion(
      id: 'q3',
      prompt: 'What is 3/4 of 20?',
      options: ['10', '12', '15', '18'],
    ),
    TakeHomeQuestion(
      id: 'q4',
      prompt: 'Simplify 6/8.',
      options: ['2/4', '3/4', '6/8', '1/2'],
    ),
    TakeHomeQuestion(
      id: 'q5',
      prompt: 'Which is the largest?',
      options: ['2/3', '1/2', '3/5', '1/3'],
    ),
  ];

  @override
  Future<TakeHomeDetail> getTakeHomeDetail(
    Session session,
    String takeHomeId,
  ) async {
    return TakeHomeDetail(
      takeHome: _takeHome(takeHomeId),
      questions: _questions(),
    );
  }

  @override
  Future<TakeHomeSubmission> submitTakeHome(
    Session session,
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  ) async {
    final correct = <int>[];
    for (var i = 0; i < answers.length && i < _correctAnswers.length; i++) {
      if (answers[i] == _correctAnswers[i]) correct.add(i);
    }
    final autoGrade = answers.isEmpty
        ? null
        : (correct.length / _correctAnswers.length * 100).round();

    return TakeHomeSubmission(
      id: _nextId('sub'),
      takeHomeId: takeHomeId,
      answers: answers,
      uploadRef: uploadRef,
      autoGrade: autoGrade,
      late: DateTime.now().isAfter(_takeHome(takeHomeId).dueDate),
      submittedAt: DateTime.now(),
    );
  }

  @override
  Future<TakeHome> gradeTakeHome(
    Session session,
    String takeHomeId,
    int grade,
    String feedback,
  ) async {
    final base = _takeHome(takeHomeId);
    return base.copyWith(
      status: TakeHomeStatus.graded,
      grade: grade,
      feedback: feedback,
    );
  }

  @override
  Future<List<TakeHome>> listSessionTakeHomes(
    Session session,
    String sessionId,
  ) async {
    // No assignments yet for this session → seed one so the tab is not empty.
    final list = _sessionTakeHomes.putIfAbsent(
      sessionId,
      () => [
        TakeHome(
          id: _nextId('th'),
          sessionId: sessionId,
          subject: 'Mathematics',
          title: 'Fractions practice',
          description: '5 quick objective questions on fractions.',
          dueDate: DateTime.now().add(const Duration(days: 1)),
          type: TakeHomeType.objective,
          status: TakeHomeStatus.pending,
        ),
      ],
    );
    return List<TakeHome>.unmodifiable(list);
  }

  @override
  Future<TakeHome> assignTakeHome(
    Session session,
    TakeHomeAssignRequest request,
  ) async {
    final title = request.title.trim();
    if (title.isEmpty) {
      throw ArgumentError('Take-home title must not be empty.');
    }
    final list = _sessionTakeHomes.putIfAbsent(request.sessionId, () => []);
    final takeHome = TakeHome(
      id: _nextId('th'),
      sessionId: request.sessionId,
      subject: request.subject,
      title: title,
      description: request.description.trim(),
      dueDate: request.dueDate,
      type: request.type,
      status: TakeHomeStatus.pending,
    );
    list.add(takeHome);
    return takeHome;
  }

  @override
  Future<CycleProgress> getCycleProgress(
    Session session,
    String cycleId,
  ) async {
    final attendance = await _enrollment.listAttendance(session, cycleId);
    final attended = attendance
        .where(
          (a) =>
              a.status == AttendanceStatus.present ||
              a.status == AttendanceStatus.late,
        )
        .length;
    final attendancePct = attendance.isEmpty
        ? 0.0
        : attended / attendance.length * 100;

    const totalSessions = 8;
    final done = attendance.length.clamp(0, totalSessions);

    return CycleProgress(
      cycleId: cycleId,
      sessionsDone: done,
      sessionsLeft: totalSessions - done,
      attendancePct: attendancePct,
      takeHomePct: 60,
      averageGrade: 82,
    );
  }
}
