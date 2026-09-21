import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_recording_service.dart';

/// Lesson recording pipeline (POC ch.6.4): canned, in-memory recordings.
///
/// The LiveKit egress call is explicitly stubbed (`_egressUrl() => null`);
/// persistence wires the real egress + storage through WITHOUT changing the
/// signatures.
class RecordingService implements IRecordingService {
  RecordingService() {
    _seed();
  }

  final List<Recording> _recordings = [];
  int _seq = 600;

  String _nextId(String prefix) => '$prefix-${++_seq}';

  /// LiveKit egress stub: returns the capture handle when egress is wired.
  String? _egressUrl(String sessionId) => null;

  void _seed() {
    final now = DateTime.now();
    _recordings.addAll([
      Recording(
        id: 'rec-001',
        sessionId: 'sess-003',
        subject: 'Science',
        tutorName: 'Jane',
        status: RecordingStatus.ready,
        url: 'https://example.com/recording/sess-003',
        durationMinutes: 30,
        recordedAt: now.subtract(const Duration(days: 2)),
        retentionUntil: now.add(const Duration(days: 88)),
      ),
      Recording(
        id: 'rec-002',
        sessionId: 'sess-005',
        subject: 'English',
        tutorName: 'David',
        durationMinutes: 30,
        status: RecordingStatus.processing,
        recordedAt: now.subtract(const Duration(hours: 1)),
      ),
      Recording(
        id: 'rec-003',
        sessionId: 'sess-007',
        subject: 'Mathematics',
        tutorName: 'Jane',
        status: RecordingStatus.failed,
        durationMinutes: 12,
        recordedAt: now.subtract(const Duration(days: 5)),
      ),
    ]);
  }

  @override
  Future<RecordingPolicy> retentionPolicy(Session session) async {
    return RecordingPolicy(demoRetentionDays: 30, cycleRetentionDays: 90);
  }

  @override
  Future<RecordingListResponse> listRecordings(
    Session session, {
    String? sessionId,
    String? status,
    int pageNo = 1,
    int pageSize = 20,
  }) async {
    var items = _recordings.toList();
    if (sessionId != null && sessionId.isNotEmpty) {
      items = items.where((r) => r.sessionId == sessionId).toList();
    }
    if (status != null && status.isNotEmpty) {
      items = items.where((r) => r.status.name == status).toList();
    }

    final total = items.length;
    final safePage = pageNo < 1 ? 1 : pageNo;
    final safeSize = pageSize < 1 ? 20 : pageSize;
    final start = ((safePage - 1) * safeSize).clamp(0, total);
    final end = (start + safeSize).clamp(0, total);

    return RecordingListResponse(
      items: items.sublist(start, end),
      pageNo: safePage,
      pageSize: safeSize,
      total: total,
      hasMore: end < total,
    );
  }

  @override
  Future<Recording> getRecording(Session session, String id) async {
    return _recordings.firstWhere(
      (r) => r.id == id,
      orElse: () => throw Exception('Recording $id not found.'),
    );
  }

  @override
  Future<Recording> startRecording(Session session, String sessionId) async {
    final existing = _recordings.where((r) => r.sessionId == sessionId);
    if (existing.isNotEmpty) return existing.first;
    final created = Recording(
      id: _nextId('rec'),
      sessionId: sessionId,
      subject: 'Mathematics',
      tutorName: 'Jane',
      durationMinutes: 30,
      status: RecordingStatus.recording,
      recordedAt: DateTime.now(),
    );
    _recordings.add(created);
    return created;
  }

  @override
  Future<Recording> stopRecording(Session session, String sessionId) async {
    final index = _recordings.indexWhere((r) => r.sessionId == sessionId);
    if (index < 0) throw Exception('Recording for $sessionId not found.');
    final updated = _recordings[index].copyWith(
      status: RecordingStatus.processing,
      durationMinutes: 30,
    );
    _recordings[index] = updated;
    return updated;
  }

  @override
  Future<Recording> processRecording(Session session, String sessionId) async {
    final index = _recordings.indexWhere((r) => r.sessionId == sessionId);
    if (index < 0) throw Exception('Recording for $sessionId not found.');
    final policy = await retentionPolicy(session);
    final url =
        _egressUrl(sessionId) ?? 'https://example.com/recording/$sessionId';
    final updated = _recordings[index].copyWith(
      status: RecordingStatus.ready,
      url: url,
      retentionUntil: DateTime.now().add(
        Duration(days: policy.cycleRetentionDays),
      ),
    );
    _recordings[index] = updated;
    return updated;
  }
}
