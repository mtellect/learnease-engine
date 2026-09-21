import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/features/notification/services/i_notification_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_enrollment_service.dart';

/// Cycles & enrollment service (POC ch.4): canned, in-memory data so the
/// enrollment/cycle journey is clickable end-to-end with zero backend.
///
/// State is held per server instance (mock); persisted logic replaces these
/// bodies WITHOUT changing the signatures.
class EnrollmentService implements IEnrollmentService {
  EnrollmentService(this._notifications) {
    _seed();
  }

  final INotificationService _notifications;

  final List<Enrollment> _enrollments = [];
  final List<Cycle> _cycles = [];
  final List<EnrollmentOffer> _offers = [];
  final List<RescheduleRequest> _reschedules = [];
  final Map<String, List<SessionAttendance>> _attendance = {};
  int _seq = 100;

  String _nextId(String prefix) => '$prefix-${++_seq}';

  void _seed() {
    final now = DateTime.now();

    final mathsLine = SubjectLine(
      id: 'line-1',
      cycleId: 'cycle-1',
      subject: 'Mathematics',
      tutorId: 'tutor-jane',
      tutorName: 'Jane',
      daysPerWeek: 2,
      sessionCount: 8,
      tutorRate: 3000,
      parentPrice: 6000,
    );
    final englishLine = SubjectLine(
      id: 'line-2',
      cycleId: 'cycle-1',
      subject: 'English',
      tutorId: 'tutor-david',
      tutorName: 'David',
      daysPerWeek: 1,
      sessionCount: 4,
      tutorRate: 3000,
      parentPrice: 6000,
    );

    _cycles.addAll([
      Cycle(
        id: 'cycle-1',
        childId: 'ward-1',
        childName: 'Kid 1',
        agentId: 'house',
        status: CycleStatus.active,
        startDate: now.subtract(const Duration(days: 7)),
        endDate: now.add(const Duration(days: 21)),
        lengthWeeks: 4,
        locked: true,
        subjectLines: [mathsLine, englishLine],
      ),
      Cycle(
        id: 'cycle-2',
        childId: 'ward-2',
        childName: 'Kid 2',
        agentId: 'house',
        status: CycleStatus.pending,
        startDate: now.add(const Duration(days: 3)),
        endDate: now.add(const Duration(days: 31)),
        lengthWeeks: 4,
        locked: false,
        subjectLines: [
          SubjectLine(
            id: 'line-3',
            cycleId: 'cycle-2',
            subject: 'Science',
            tutorId: 'tutor-jane',
            tutorName: 'Jane',
            daysPerWeek: 1,
            sessionCount: 4,
            tutorRate: 3000,
            parentPrice: 6000,
          ),
        ],
      ),
    ]);

    _enrollments.addAll([
      Enrollment(
        id: 'enr-1',
        cycleId: 'cycle-1',
        childId: 'ward-1',
        childName: 'Kid 1',
        parentId: 'parent-adaeze',
        status: EnrollmentStatus.active,
        totalFee: 72000,
        createdAt: now.subtract(const Duration(days: 7)),
      ),
      Enrollment(
        id: 'enr-2',
        cycleId: 'cycle-2',
        childId: 'ward-2',
        childName: 'Kid 2',
        parentId: 'parent-adaeze',
        status: EnrollmentStatus.pending,
        totalFee: 24000,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      Enrollment(
        id: 'enr-3',
        cycleId: 'cycle-0',
        childId: 'ward-1',
        childName: 'Kid 1',
        parentId: 'parent-adaeze',
        status: EnrollmentStatus.completed,
        totalFee: 72000,
        createdAt: now.subtract(const Duration(days: 40)),
      ),
    ]);

    _offers.add(
      EnrollmentOffer(
        id: 'offer-1',
        childId: 'ward-1',
        childName: 'Kid 1',
        subjectLines: [mathsLine],
        price: 48000,
        status: OfferStatus.pending,
        expiresAt: now.add(const Duration(days: 2)),
        createdAt: now,
      ),
    );

    _attendance['cycle-1'] = [
      SessionAttendance(
        sessionId: 'sess-001',
        studentId: 'ward-1',
        status: AttendanceStatus.present,
        joinAt: now.subtract(const Duration(days: 6)),
        leaveAt: now
            .subtract(const Duration(days: 6))
            .add(const Duration(minutes: 30)),
      ),
      SessionAttendance(
        sessionId: 'sess-002',
        studentId: 'ward-1',
        status: AttendanceStatus.late,
        joinAt: now.subtract(const Duration(days: 4)),
        leaveAt: now
            .subtract(const Duration(days: 4))
            .add(const Duration(minutes: 25)),
      ),
      SessionAttendance(
        sessionId: 'sess-003',
        studentId: 'ward-1',
        status: AttendanceStatus.absent,
      ),
    ];
  }

  @override
  Future<EnrollmentListResponse> listEnrollments(
    Session session, {
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'createdAt',
    bool ascending = false,
  }) async {
    var items = _enrollments.toList();

    if (status != null && status.isNotEmpty) {
      items = items.where((e) => e.status.name == status).toList();
    }
    if (search != null && search.isNotEmpty) {
      final q = search.toLowerCase();
      items = items
          .where((e) => e.childName.toLowerCase().contains(q))
          .toList();
    }

    int compare(Enrollment a, Enrollment b) => switch (orderBy) {
      'childName' => a.childName.compareTo(b.childName),
      'totalFee' => a.totalFee.compareTo(b.totalFee),
      'status' => a.status.name.compareTo(b.status.name),
      _ => a.createdAt.compareTo(b.createdAt),
    };
    items.sort((a, b) => ascending ? compare(a, b) : compare(b, a));

    final total = items.length;
    final start = ((pageNo - 1) * pageSize).clamp(0, total);
    final end = (start + pageSize).clamp(0, total);
    final page = items.sublist(start, end);

    return EnrollmentListResponse(
      items: page,
      pageNo: pageNo,
      pageSize: pageSize,
      total: total,
      hasMore: end < total,
    );
  }

  @override
  Future<Enrollment> getEnrollment(Session session, String id) async {
    return _enrollments.firstWhere(
      (e) => e.id == id,
      orElse: () => throw Exception('Enrollment $id not found.'),
    );
  }

  @override
  Future<List<Cycle>> listChildCycles(Session session, String childId) async {
    return _cycles.where((c) => c.childId == childId).toList();
  }

  @override
  Future<Cycle> getCycle(Session session, String id) async {
    return _cycles.firstWhere(
      (c) => c.id == id,
      orElse: () => throw Exception('Cycle $id not found.'),
    );
  }

  @override
  Future<EnrollmentOffer> getOffer(Session session, String offerId) async {
    return _offers.firstWhere(
      (o) => o.id == offerId,
      orElse: () => throw Exception('Offer $offerId not found.'),
    );
  }

  @override
  Future<Enrollment> acceptOffer(Session session, String offerId) async {
    final index = _offers.indexWhere((o) => o.id == offerId);
    if (index < 0) throw Exception('Offer $offerId not found.');
    final offer = _offers[index];
    _offers[index] = offer.copyWith(status: OfferStatus.accepted);

    final now = DateTime.now();
    final cycleId = _nextId('cycle');
    final cycle = Cycle(
      id: cycleId,
      childId: offer.childId,
      childName: offer.childName,
      agentId: 'house',
      status: CycleStatus.active,
      startDate: now,
      endDate: now.add(const Duration(days: 28)),
      lengthWeeks: 4,
      locked: true,
      subjectLines: offer.subjectLines
          .map((l) => l.copyWith(cycleId: cycleId))
          .toList(),
    );
    _cycles.add(cycle);

    final enrollment = Enrollment(
      id: _nextId('enr'),
      cycleId: cycleId,
      childId: offer.childId,
      childName: offer.childName,
      parentId: 'parent-adaeze',
      status: EnrollmentStatus.active,
      totalFee: offer.price,
      createdAt: now,
    );
    _enrollments.add(enrollment);
    // Transactional receipt for the paying parent (ch.10.1: unmutable).
    await _notifications.send(
      session,
      'payment',
      enrollment.parentId,
      'Cycle payment confirmed',
      '${enrollment.childName} is enrolled — cycle ${enrollment.cycleId} is now active.',
      transactional: true,
    );
    return enrollment;
  }

  @override
  Future<Cycle> attemptAddSubject(
    Session session,
    String cycleId,
    String subject,
  ) async {
    final index = _cycles.indexWhere((c) => c.id == cycleId);
    if (index < 0) throw Exception('Cycle $cycleId not found.');
    final cycle = _cycles[index];
    if (cycle.locked) {
      throw CycleLockedException(
        message:
            'Subjects cannot be added during an active cycle. '
            'Available next cycle.',
      );
    }
    final line = SubjectLine(
      id: _nextId('line'),
      cycleId: cycle.id,
      subject: subject,
      tutorId: '',
      tutorName: 'Unassigned',
      daysPerWeek: 1,
      sessionCount: 4,
      tutorRate: 3000,
      parentPrice: 6000,
    );
    final updated = cycle.copyWith(
      subjectLines: [...cycle.subjectLines, line],
    );
    _cycles[index] = updated;
    return updated;
  }

  @override
  Future<RescheduleRequest> requestReschedule(
    Session session,
    RescheduleRequest request,
  ) async {
    final stored = request.id.isEmpty
        ? request.copyWith(
            id: _nextId('rsch'),
            status: RescheduleStatus.pending,
          )
        : request.copyWith(status: RescheduleStatus.pending);
    _reschedules.add(stored);
    return stored;
  }

  @override
  Future<RescheduleRequest> approveReschedule(
    Session session,
    String requestId,
  ) async {
    final index = _reschedules.indexWhere((r) => r.id == requestId);
    if (index < 0) throw Exception('Reschedule request $requestId not found.');
    final updated = _reschedules[index].copyWith(
      status: RescheduleStatus.approved,
    );
    _reschedules[index] = updated;
    return updated;
  }

  @override
  Future<Cycle> requestRetake(Session session, String cycleId) async {
    final index = _cycles.indexWhere((c) => c.id == cycleId);
    if (index < 0) throw Exception('Cycle $cycleId not found.');
    final updated = _cycles[index].copyWith(
      status: CycleStatus.retakeOffered,
    );
    _cycles[index] = updated;
    return updated;
  }

  @override
  Future<Cycle> approveRetake(Session session, String cycleId) async {
    final index = _cycles.indexWhere((c) => c.id == cycleId);
    if (index < 0) throw Exception('Cycle $cycleId not found.');
    final old = _cycles[index];
    final newId = _nextId('cycle');
    final clone = Cycle(
      id: newId,
      childId: old.childId,
      childName: old.childName,
      agentId: old.agentId,
      status: CycleStatus.active,
      startDate: old.endDate,
      endDate: old.endDate.add(Duration(days: 7 * old.lengthWeeks)),
      lengthWeeks: old.lengthWeeks,
      locked: true,
      subjectLines: old.subjectLines
          .map((l) => l.copyWith(id: _nextId('line'), cycleId: newId))
          .toList(),
    );
    _cycles.add(clone);
    return clone;
  }

  @override
  Future<Cycle> completeCycle(Session session, String cycleId) async {
    final index = _cycles.indexWhere((c) => c.id == cycleId);
    if (index < 0) throw Exception('Cycle $cycleId not found.');
    final updated = _cycles[index].copyWith(
      status: CycleStatus.completed,
      locked: false,
    );
    _cycles[index] = updated;

    final enrollmentIndex = _enrollments.indexWhere(
      (e) => e.cycleId == cycleId,
    );
    if (enrollmentIndex >= 0) {
      _enrollments[enrollmentIndex] = _enrollments[enrollmentIndex].copyWith(
        status: EnrollmentStatus.completed,
      );
    }
    return updated;
  }

  @override
  Future<List<SessionAttendance>> listAttendance(
    Session session,
    String cycleId,
  ) async {
    return _attendance[cycleId] ?? [];
  }
}
