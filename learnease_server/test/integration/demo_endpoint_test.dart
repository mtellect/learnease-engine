import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the Step-1 demo funnel endpoint.
///
/// The endpoint delegates to [IDemoService] via get_it, so tests must register
/// services first (same as `lib/server.dart` does at boot). The canned data
/// must honour the contract the Flutter demo wizard relies on, so persistence
/// can replace the stub bodies without breaking the client.
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Demo endpoint', (sessionBuilder, endpoints) {
    test('listSubjects exposes the free-demo catalog with caps', () async {
      final subjects = await endpoints.demo.listSubjects(sessionBuilder);
      expect(subjects, hasLength(3));
      expect(
        subjects.map((s) => s.code).toSet(),
        containsAll(<String>{'maths', 'english', 'science'}),
      );
      for (final s in subjects) {
        expect(s.name, isNotEmpty);
        expect(s.demosMax, 3);
        expect(s.demosUsed, inInclusiveRange(0, s.demosMax));
      }
    });

    test('myWards returns the parent\'s children', () async {
      final wards = await endpoints.demo.myWards(sessionBuilder);
      expect(wards, hasLength(2));
      expect(wards.map((w) => w.id).toSet(), hasLength(2));
      for (final w in wards) {
        expect(w.name, isNotEmpty);
      }
    });

    test('rankTutors filters by subject and falls back to all', () async {
      final maths = await endpoints.demo.rankTutors(sessionBuilder, 'maths');
      expect(maths, isNotEmpty);
      expect(maths.every((t) => t.subjectCodes.contains('maths')), isTrue);
      for (final t in maths) {
        expect(t.rating, greaterThan(0));
        expect(t.reasons, isNotEmpty);
      }

      final unknown = await endpoints.demo.rankTutors(sessionBuilder, 'nope');
      expect(unknown, hasLength(2));
    });

    test('tutorSlots binds slots to the tutor with a valid window', () async {
      final slots = await endpoints.demo.tutorSlots(
        sessionBuilder,
        'tutor-jane',
      );
      expect(slots, isNotEmpty);
      for (final s in slots) {
        expect(s.tutorId, 'tutor-jane');
        expect(s.end.isAfter(s.start), isTrue);
        expect(s.label, isNotEmpty);
      }
    });

    test('requestDemo echoes the selection under the house agent', () async {
      final booking = await endpoints.demo.requestDemo(
        sessionBuilder,
        'ward-2',
        'english',
        'tutor-david',
        'slot-2',
      );
      expect(booking.ward.id, 'ward-2');
      expect(booking.subject.code, 'english');
      expect(booking.tutor.id, 'tutor-david');
      expect(booking.slot.id, 'slot-2');
      expect(booking.owningAgentId, 'house');
    });

    test('demoResult returns sanitized strengths for the booking', () async {
      final view = await endpoints.demo.demoResult(sessionBuilder, 'demo-xyz');
      expect(view.booking.id, 'demo-xyz');
      expect(view.strengths, isNotEmpty);
      expect(view.headline, isNotEmpty);
    });
  });
}
