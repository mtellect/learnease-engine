import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Step-1 demo funnel placeholder endpoint (F0, POC ch.3.2).
//
// PLACEHOLDER (Sprint 1): every method returns canned stub data so the
// Flutter demo journey is clickable end-to-end with zero backend. Sprint 1
// replaces the bodies with persisted logic (max-3 cap, ranked queue with
// 4h accept windows + cascade, dual-visibility assessments, attribution)
// WITHOUT changing these signatures — the generated client stays compatible.

/// Step-1 demo funnel (free per-subject demos, tutor matching, booking).
class DemoEndpoint extends Endpoint {
  static final _maths = DemoSubject(
    code: 'maths',
    name: 'Mathematics',
    demosUsed: 0,
    demosMax: 3,
  );
  static final _english = DemoSubject(
    code: 'english',
    name: 'English',
    demosUsed: 1,
    demosMax: 3,
  );
  static final _science = DemoSubject(
    code: 'science',
    name: 'Science',
    demosUsed: 3,
    demosMax: 3,
  );

  static final _jane = DemoTutor(
    id: 'tutor-jane',
    name: 'Jane',
    subjectCodes: ['maths', 'science'],
    rating: 4.8,
    reasons: [
      DemoTutorReason(text: 'Teaches Mathematics'),
      DemoTutorReason(text: 'Free Tue 4:00 PM'),
      DemoTutorReason(text: '4.8 parent rating'),
    ],
  );
  static final _david = DemoTutor(
    id: 'tutor-david',
    name: 'David',
    subjectCodes: ['english'],
    rating: 4.6,
    reasons: [
      DemoTutorReason(text: 'Teaches English'),
      DemoTutorReason(text: 'Free Wed 3:30 PM'),
      DemoTutorReason(text: '4.6 parent rating'),
    ],
  );

  static final _wards = [
    DemoWard(id: 'ward-1', name: 'Kid 1'),
    DemoWard(id: 'ward-2', name: 'Kid 2'),
  ];

  /// Subjects offered for free demos (catalog stub).
  Future<List<DemoSubject>> listSubjects(Session session) async {
    return [_maths, _english, _science];
  }

  /// The signed-in parent's children (stub identity: Adaeze + 2 wards).
  Future<List<DemoWard>> myWards(Session session) async {
    return _wards;
  }

  /// Ranked tutor candidates for [subjectCode] (transparent boring ranking).
  Future<List<DemoTutor>> rankTutors(
    Session session,
    String subjectCode,
  ) async {
    final tutors = [
      _jane,
      _david,
    ].where((t) => t.subjectCodes.contains(subjectCode)).toList();
    if (tutors.isEmpty) return [_jane, _david];
    return tutors;
  }

  /// Bookable slots for [tutorId] (tutor weekly availability stub).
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

  /// Confirms a demo booking (canned: always succeeds, owned by house agent).
  Future<DemoBooking> requestDemo(
    Session session,
    String wardId,
    String subjectCode,
    String tutorId,
    String slotId,
  ) async {
    final ward = _wards.firstWhere(
      (w) => w.id == wardId,
      orElse: () => _wards.first,
    );
    final subject = [_maths, _english, _science].firstWhere(
      (s) => s.code == subjectCode,
      orElse: () => _maths,
    );
    final tutor = [_jane, _david].firstWhere(
      (t) => t.id == tutorId,
      orElse: () => _jane,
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

  /// Parent-visible post-demo outcome (strengths only, Q9).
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
