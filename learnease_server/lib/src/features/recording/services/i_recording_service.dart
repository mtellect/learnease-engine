import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Lesson recording pipeline contract (POC ch.6.4): record > process > replay.
///
/// The LiveKit egress call is explicitly stubbed; persistence wires it through
/// WITHOUT changing these signatures.
abstract class IRecordingService {
  /// Demo-cycle retention in days (30) and full-cycle retention (90).
  Future<RecordingPolicy> retentionPolicy(Session session);

  /// Recordings with optional session/status filter + paging.
  Future<RecordingListResponse> listRecordings(
    Session session, {
    String? sessionId,
    String? status,
    int pageNo = 1,
    int pageSize = 20,
  });

  /// A single recording by id.
  Future<Recording> getRecording(Session session, String id);

  /// Starts recording a live session (egress stubbed).
  Future<Recording> startRecording(Session session, String sessionId);

  /// Stops the capture; the recording moves to `processing`.
  Future<Recording> stopRecording(Session session, String sessionId);

  /// Runs the processing job; on success the replay URL + retention date land.
  Future<Recording> processRecording(Session session, String sessionId);
}
