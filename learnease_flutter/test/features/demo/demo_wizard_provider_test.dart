
import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/onboarding/providers/demo/demo_wizard_provider.dart';
import 'package:learnease_flutter/features/onboarding/services/i_demo_service.dart';

class _FakeDemoService implements IDemoService {
  static final _tutor = DemoTutor(
    id: 'tutor-jane',
    name: 'Jane',
    subjectCodes: ['maths'],
    rating: 4.8,
    reasons: [DemoTutorReason(text: 'Teaches Mathematics')],
  );

  static DemoBooking _booking() => DemoBooking(
    id: 'demo-1',
    ward: DemoWard(id: 'ward-1', name: 'Kid 1'),
    subject: DemoSubject(
      code: 'maths',
      name: 'Mathematics',
      demosUsed: 0,
      demosMax: 3,
    ),
    tutor: _tutor,
    slot: DemoSlot(
      id: 'slot-1',
      tutorId: 'tutor-jane',
      start: DateTime.utc(2026, 9, 23, 15),
      end: DateTime.utc(2026, 9, 23, 15, 30),
      label: 'Tue 4:00 PM',
    ),
    owningAgentId: 'house',
  );

  @override
  Future<List<DemoWard>> wards() async => [
    DemoWard(id: 'ward-1', name: 'Kid 1'),
  ];

  @override
  Future<List<DemoSubject>> subjects() async => [
    DemoSubject(code: 'maths', name: 'Mathematics', demosUsed: 0, demosMax: 3),
  ];

  @override
  Future<List<DemoTutor>> tutors(String subjectCode) async => [_tutor];

  @override
  Future<List<DemoSlot>> slots(String tutorId) async => [_booking().slot];

  @override
  Future<DemoBooking> book({
    required String wardId,
    required String subjectCode,
    required String tutorId,
    required String slotId,
  }) async => _booking();

  @override
  Future<DemoAssessmentView> result(String bookingId) async =>
      DemoAssessmentView(
        booking: _booking(),
        strengths: const ['Strong number sense'],
        headline: 'Ready for Fractions 2',
      );
}

void main() {
  DemoWizardProvider providerFor(IDemoService service) =>
      DemoWizardProvider(service);

  group('DemoWizardProvider', () {
    test('load fills wards/subjects and preselects first ward', () async {
      final provider = providerFor(_FakeDemoService());
      expect(provider.loading, isFalse);
      final future = provider.load();
      expect(provider.loading, isTrue);
      await future;
      expect(provider.loading, isFalse);
      expect(provider.error, isNull);
      expect(provider.wards.map((w) => w.id), ['ward-1']);
      expect(provider.draft.wardId, 'ward-1');
      expect(provider.draft.canPickTutor, isFalse);
    });

    test('selectWard/selectSubject drive the draft guards', () async {
      final provider = providerFor(_FakeDemoService());
      await provider.load();
      provider.selectSubject(
        DemoSubject(
          code: 'maths',
          name: 'Mathematics',
          demosUsed: 0,
          demosMax: 3,
        ),
      );
      expect(provider.draft.canPickTutor, isTrue);
      expect(provider.draft.subjectName, 'Mathematics');
    });

    test('load surfaces errors', () async {
      final provider = providerFor(_ThrowingService());
      await provider.load();
      expect(provider.error, isNotNull);
      expect(provider.loading, isFalse);
    });

    test('full journey: tutors > slots > book > result', () async {
      final provider = providerFor(_FakeDemoService());
      await provider.load();
      provider.selectSubject(
        DemoSubject(
          code: 'maths',
          name: 'Mathematics',
          demosUsed: 0,
          demosMax: 3,
        ),
      );

      await provider.loadTutors();
      expect(provider.tutors.map((t) => t.id), ['tutor-jane']);
      provider.selectTutor(provider.tutors.first);
      expect(provider.draft.canPickSlot, isTrue);

      await provider.loadSlots();
      expect(provider.slots.map((s) => s.id), ['slot-1']);
      provider.selectSlot(provider.slots.first);
      expect(provider.draft.canConfirm, isTrue);

      await provider.confirmBooking(
        onError: (e) {},
        onSuccess: (value) {},
      );
      expect(provider.error, isNull);
      expect(provider.booking?.id, 'demo-1');

      await provider.loadResult('demo-1');
      expect(provider.assessment?.headline, 'Ready for Fractions 2');
      expect(provider.assessment?.strengths, ['Strong number sense']);
    });
  });
}

class _ThrowingService implements IDemoService {
  @override
  Future<List<DemoWard>> wards() => throw Exception('offline');
  @override
  Future<List<DemoSubject>> subjects() => throw Exception('offline');
  @override
  Future<List<DemoTutor>> tutors(String subjectCode) =>
      throw UnimplementedError();
  @override
  Future<List<DemoSlot>> slots(String tutorId) => throw UnimplementedError();
  @override
  Future<DemoBooking> book({
    required String wardId,
    required String subjectCode,
    required String tutorId,
    required String slotId,
  }) => throw UnimplementedError();
  @override
  Future<DemoAssessmentView> result(String bookingId) =>
      throw UnimplementedError();
}
