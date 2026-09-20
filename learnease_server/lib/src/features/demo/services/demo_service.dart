import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_demo_service.dart';

/// Step-1 demo funnel service (POC): canned stub data so the Flutter demo
/// journey is clickable end-to-end with zero backend.
///
/// Persisted logic replaces these bodies WITHOUT changing the signatures.
class DemoService implements IDemoService {
  List<DemoTutor> _tutors() => [
    DemoTutor(
      id: 'tutor-jane',
      name: 'Jane',
      subjectCodes: ['maths', 'science'],
      rating: 4.8,
      reasons: [
        DemoTutorReason(text: 'Teaches Mathematics'),
        DemoTutorReason(text: 'Free Tue 4:00 PM'),
        DemoTutorReason(text: '4.8 parent rating'),
      ],
    ),
    DemoTutor(
      id: 'tutor-david',
      name: 'David',
      subjectCodes: ['english'],
      rating: 4.6,
      reasons: [
        DemoTutorReason(text: 'Teaches English'),
        DemoTutorReason(text: 'Free Wed 3:30 PM'),
        DemoTutorReason(text: '4.6 parent rating'),
      ],
    ),
  ];

  List<DemoWard> _wards() => [
    DemoWard(id: 'ward-1', name: 'Kid 1'),
    DemoWard(id: 'ward-2', name: 'Kid 2'),
  ];

  List<DemoSubject> _subjects() => [
    DemoSubject(code: 'maths', name: 'Mathematics', demosUsed: 0, demosMax: 3),
    DemoSubject(code: 'english', name: 'English', demosUsed: 1, demosMax: 3),
    DemoSubject(code: 'science', name: 'Science', demosUsed: 3, demosMax: 3),
  ];

  @override
  Future<List<DemoSubject>> listSubjects(Session session) async {
    return _subjects();
  }

  @override
  Future<List<DemoWard>> myWards(Session session) async {
    return _wards();
  }

  @override
  Future<List<DemoTutor>> rankTutors(
    Session session,
    String subjectCode,
  ) async {
    final tutors = _tutors()
        .where(
          (t) => t.subjectCodes.contains(subjectCode),
        )
        .toList();
    if (tutors.isEmpty) return _tutors();
    return tutors;
  }

  @override
  Future<List<DemoSlot>> tutorSlots(Session session, String tutorId) async {
    final base = DateTime.utc(2026, 9, 23, 15, 0);
    return [
      DemoSlot(
        id: 'slot-1',
        tutorId: tutorId,
        start: base,
        end: base.add(const Duration(minutes: 30)),
        label: 'Tue 4:00 PM',
      ),
      DemoSlot(
        id: 'slot-2',
        tutorId: tutorId,
        start: base.add(const Duration(days: 1)),
        end: base.add(const Duration(days: 1, minutes: 30)),
        label: 'Wed 4:00 PM',
      ),
    ];
  }

  @override
  Future<DemoBooking> requestDemo(
    Session session,
    String wardId,
    String subjectCode,
    String tutorId,
    String slotId,
  ) async {
    final wards = _wards();
    final subjects = _subjects();
    final tutors = _tutors();
    final ward = wards.firstWhere(
      (w) => w.id == wardId,
      orElse: () => wards.first,
    );
    final subject = subjects.firstWhere(
      (s) => s.code == subjectCode,
      orElse: () => subjects.first,
    );
    final tutor = tutors.firstWhere(
      (t) => t.id == tutorId,
      orElse: () => tutors.first,
    );
    final slots = await tutorSlots(session, tutor.id);
    final slot = slots.firstWhere(
      (s) => s.id == slotId,
      orElse: () => slots.first,
    );
    return DemoBooking(
      id: 'demo-1',
      ward: ward,
      subject: subject,
      tutor: tutor,
      slot: slot,
      owningAgentId: 'house',
    );
  }

  @override
  Future<DemoAssessmentView> demoResult(
    Session session,
    String bookingId,
  ) async {
    final booking = await requestDemo(
      session,
      'ward-1',
      'maths',
      'tutor-jane',
      'slot-1',
    );
    return DemoAssessmentView(
      booking: DemoBooking(
        id: bookingId,
        ward: booking.ward,
        subject: booking.subject,
        tutor: booking.tutor,
        slot: booking.slot,
        owningAgentId: booking.owningAgentId,
      ),
      strengths: const [
        'Strong number sense',
        'Fractions intuition forming',
        'Asks great questions',
      ],
      headline: 'Ready for Fractions 2',
    );
  }
}
