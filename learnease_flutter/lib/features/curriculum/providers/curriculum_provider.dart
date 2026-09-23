import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import 'package:learnease_flutter/features/curriculum/services/i_curriculum_service.dart';

/// Curriculum browsing state (POC ch.11).
///
/// Manages topic tree loading per subject × track, and plan creation.
class CurriculumProvider extends ChangeNotifier {
  final ICurriculumService _service;

  CurriculumProvider(this._service);

  List<TopicNode> _tree = [];
  List<String> _subjects = [];
  CurriculumPlan? _plan;
  bool _loading = false;
  String? _error;

  List<TopicNode> get tree => _tree;
  List<String> get subjects => _subjects;
  CurriculumPlan? get plan => _plan;
  bool get loading => _loading;
  String? get error => _error;

  /// Load available subjects for a track.
  Future<void> loadSubjects(CurriculumTrack track) async {
    try {
      _subjects = await _service.getSubjects(track);
      notifyListeners();
    } catch (e) {
      _error = '$e';
      notifyListeners();
    }
  }

  /// Load the topic tree for a subject and track.
  Future<void> loadTree({
    required String subjectCode,
    required CurriculumTrack track,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _tree = await _service.getTopicTree(subjectCode, track);
    } catch (e) {
      _error = '$e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Load an existing plan for a cycle + subject line.
  Future<void> loadPlan(String cycleId, String subjectLineId) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _plan = await _service.getPlan(cycleId, subjectLineId);
    } catch (e) {
      _error = '$e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Create a plan for a cycle + subject line.
  Future<void> createPlan({
    required String cycleId,
    required String subjectLineId,
    required String subjectCode,
    required CurriculumTrack track,
    required List<String> topicIds,
    required Map<int, String> sessionTopicMap,
    required VoidCallback onSuccess,
    required void Function(String error) onError,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _plan = await _service.createPlan(
        cycleId,
        subjectLineId,
        subjectCode,
        track,
        topicIds,
        sessionTopicMap,
      );
      _loading = false;
      notifyListeners();
      onSuccess();
    } catch (e) {
      final msg = '$e';
      _error = msg;
      _loading = false;
      notifyListeners();
      onError(msg);
    }
  }
}
