import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_flutter/features/onboarding/models/demo_draft.dart';

void main() {
  group('DemoDraft', () {
    test('starts empty with no step unlocked', () {
      const draft = DemoDraft();
      expect(draft.canPickTutor, isFalse);
      expect(draft.canPickSlot, isFalse);
      expect(draft.canConfirm, isFalse);
    });

    test('unlocks steps in order as fields fill', () {
      final draft = const DemoDraft(
        wardId: 'ward-1',
        wardName: 'Kid 1',
      ).copyWith(subjectCode: 'maths', subjectName: 'Mathematics');
      expect(draft.canPickTutor, isTrue);
      expect(draft.canPickSlot, isFalse);

      final withTutor = draft.copyWith(
        tutorId: 'tutor-jane',
        tutorName: 'Jane',
      );
      expect(withTutor.canPickSlot, isTrue);
      expect(withTutor.canConfirm, isFalse);

      final complete = withTutor.copyWith(
        slotId: 'slot-1',
        slotLabel: 'Tue 4:00 PM',
      );
      expect(complete.canConfirm, isTrue);
    });

    test('copyWith preserves untouched fields', () {
      const draft = DemoDraft(wardId: 'ward-1', subjectCode: 'maths');
      final next = draft.copyWith(tutorId: 'tutor-jane');
      expect(next.wardId, 'ward-1');
      expect(next.subjectCode, 'maths');
      expect(next.tutorId, 'tutor-jane');
      expect(next.slotId, isNull);
    });
  });
}
