import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../models/agent_application.dart';
import '../../services/i_agent_join_service.dart';
import 'agent_wizard_provider_state.dart';

export '../../models/agent_application.dart';

/// Agent join wizard logic (dey_chop provider convention).
class AgentWizardProvider extends ValueNotifier<AgentWizardProviderState> {
  final IAgentJoinService _service;

  AgentWizardProvider(this._service) : super(const AgentWizardProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<AgentSubjectOption> get subjects => value.subjects;
  List<AgentSeatTier> get tiers => value.tiers;
  AgentApplicationResult? get result => value.result;
  AgentApplication get application => value.application;

  void _updateState(
    AgentWizardProviderState Function(AgentWizardProviderState) cb,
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

  Future<void> loadTiers() async {
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final tiers = await _service.availableTiers();
      _updateState((s) => s.copyWith(tiers: tiers, loading: false));
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  void updateAcademy({String? academyName, String? description}) {
    _updateState(
      (s) => s.copyWith(
        application: s.application.copyWith(
          academyName: academyName ?? s.application.academyName,
          description: description ?? s.application.description,
        ),
      ),
    );
  }

  void updateContact({String? phone, String? email}) {
    _updateState(
      (s) => s.copyWith(
        application: s.application.copyWith(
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

  void selectTier(String tierId) {
    _updateState(
      (s) => s.copyWith(
        application: s.application.copyWith(seatTier: tierId),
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
        AgentApplicationRequest(
          academyName: app.academyName!,
          description: app.description ?? '',
          phone: app.phone!,
          email: app.email!,
          subjectCodes: app.subjectCodes,
          seatTier: app.seatTier!,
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
