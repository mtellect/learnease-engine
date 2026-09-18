import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../models/demo_draft.dart';
import '../../services/i_demo_service.dart';
import 'demo_wizard_provider_state.dart';

export '../../models/demo_draft.dart';

/// Step-1 wizard logic (dey_chop provider convention).
///
/// Layering rule: providers talk to services, widgets talk to providers,
/// services talk to the endpoint client. A [ValueNotifier] over the freezed
/// [DemoWizardProviderState]; every mutation goes through [_updateState].
class DemoWizardProvider extends ValueNotifier<DemoWizardProviderState> {
  final IDemoService _service;

  DemoWizardProvider(this._service) : super(const DemoWizardProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<DemoWard> get wards => value.wards;
  List<DemoSubject> get subjects => value.subjects;
  List<DemoTutor> get tutors => value.tutors;
  List<DemoSlot> get slots => value.slots;
  DemoBooking? get booking => value.booking;
  DemoAssessmentView? get assessment => value.assessment;
  DemoDraft get draft => value.draft;

  void _updateState(
    DemoWizardProviderState Function(DemoWizardProviderState) cb,
  ) => value = cb(value);

  Future<void> load() async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final results = await Future.wait([
        _service.wards(),
        _service.subjects(),
      ]);
      final wards = (results[0] as List).cast<DemoWard>();
      final subjects = (results[1] as List).cast<DemoSubject>();
      var draft = value.draft;
      if (draft.wardId == null && wards.isNotEmpty) {
        draft = draft.copyWith(
          wardId: wards.first.id,
          wardName: wards.first.name,
        );
      }
      _updateState(
        (s) => s.copyWith(
          wards: wards,
          subjects: subjects,
          draft: draft,
          loading: false,
        ),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  void selectWard(DemoWard ward) {
    _updateState(
      (s) => s.copyWith(
        draft: s.draft.copyWith(wardId: ward.id, wardName: ward.name),
      ),
    );
  }

  void selectSubject(DemoSubject subject) {
    _updateState(
      (s) => s.copyWith(
        draft: s.draft.copyWith(
          subjectCode: subject.code,
          subjectName: subject.name,
        ),
      ),
    );
  }

  Future<void> loadTutors() async {
    assert(value.draft.canPickTutor, 'loadTutors needs ward + subject');
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final tutors = await _service.tutors(value.draft.subjectCode!);
      _updateState((s) => s.copyWith(tutors: tutors, loading: false));
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  void selectTutor(DemoTutor tutor) {
    _updateState(
      (s) => s.copyWith(
        draft: s.draft.copyWith(tutorId: tutor.id, tutorName: tutor.name),
      ),
    );
  }

  Future<void> loadSlots() async {
    assert(value.draft.canPickSlot, 'loadSlots needs a tutor');
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final slots = await _service.slots(value.draft.tutorId!);
      _updateState((s) => s.copyWith(slots: slots, loading: false));
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  void selectSlot(DemoSlot slot) {
    _updateState(
      (s) => s.copyWith(
        draft: s.draft.copyWith(slotId: slot.id, slotLabel: slot.label),
      ),
    );
  }

  /// Confirms the booking from the completed draft. Null [booking]
  /// afterwards means failure — check [error].
  Future<void> confirmBooking({
    required ValueChanged<DemoBooking> onSuccess,
    required void Function(String error) onError,
  }) async {
    final draft = value.draft;
    assert(draft.canConfirm, 'confirmBooking needs a complete draft');
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final booking = await _service.book(
        wardId: draft.wardId!,
        subjectCode: draft.subjectCode!,
        tutorId: draft.tutorId!,
        slotId: draft.slotId!,
      );
      _updateState((s) => s.copyWith(booking: booking, loading: false));
      onSuccess(booking);
    } catch (e) {
      final msg = '$e';
      _updateState((s) => s.copyWith(error: msg, loading: false));
      onError(msg);
    }
  }

  Future<void> loadResult(String bookingId) async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final assessment = await _service.result(bookingId);
      _updateState(
        (s) => s.copyWith(assessment: assessment, loading: false),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }
}
