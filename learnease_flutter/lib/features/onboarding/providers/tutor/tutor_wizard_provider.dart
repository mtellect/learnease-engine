import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../models/tutor_application_draft.dart';
import '../../services/i_tutor_join_service.dart';
import 'tutor_wizard_provider_state.dart';

export '../../models/tutor_application_draft.dart';

/// Tutor join wizard logic (dey_chop provider convention).
class TutorWizardProvider extends ValueNotifier<TutorWizardProviderState> {
  final ITutorJoinService _service;

  TutorWizardProvider(this._service) : super(const TutorWizardProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<TutorSubjectOption> get subjects => value.subjects;
  List<TutorSlotOption> get slots => value.slots;
  TutorApplicationResult? get result => value.result;
  TutorApplicationDraft get application => value.application;

  void _updateState(
    TutorWizardProviderState Function(TutorWizardProviderState) cb,
  ) => value = cb(value);

  Future<void> loadSubjects() async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final subjects = await _service.availableSubjects();
      _updateState((s) => s.copyWith(subjects: subjects, loading: false));
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> loadSlots() async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final slots = await _service.availableSlots();
      _updateState((s) => s.copyWith(slots: slots, loading: false));
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  void updateProfile({String? fullName, String? phone, String? email}) {
    _updateState(
      (s) => s.copyWith(
        application: s.application.copyWith(
          fullName: fullName ?? s.application.fullName,
          phone: phone ?? s.application.phone,
          email: email ?? s.application.email,
        ),
      ),
    );
  }

  void toggleSubject(String code) {
    _updateState((s) {
      final codes = List<String>.from(s.application.subjectCodes);
      if (codes.contains(code)) {
        codes.remove(code);
      } else {
        codes.add(code);
      }
      return s.copyWith(
        application: s.application.copyWith(subjectCodes: codes),
      );
    });
  }

  void toggleSlot(String slotId) {
    _updateState((s) {
      final slots = List<String>.from(s.application.availableSlots);
      if (slots.contains(slotId)) {
        slots.remove(slotId);
      } else {
        slots.add(slotId);
      }
      return s.copyWith(
        application: s.application.copyWith(availableSlots: slots),
      );
    });
  }

  void submitKyc() {
    _updateState(
      (s) => s.copyWith(
        application: s.application.copyWith(kycSubmitted: true),
      ),
    );
  }

  Future<void> submit({
    required VoidCallback onSuccess,
    required void Function(String error) onError,
  }) async {
    final app = value.application;
    assert(app.isComplete, 'submit needs a complete application');
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final result = await _service.submit(
        TutorApplicationRequest(
          fullName: app.fullName!,
          phone: app.phone!,
          email: app.email!,
          subjectCodes: app.subjectCodes,
          availableSlots: app.availableSlots,
          kycSubmitted: app.kycSubmitted,
        ),
      );
      _updateState((s) => s.copyWith(result: result, loading: false));
      onSuccess();
    } catch (e) {
      final msg = '$e';
      _updateState((s) => s.copyWith(error: msg, loading: false));
      onError(msg);
    }
  }
}
