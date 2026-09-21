import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/recording/services/i_recording_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Lesson recording pipeline endpoint (POC ch.6.4).
//
// Thin delegation layer over [IRecordingService] (registered via
// [StartupService]).

/// Recordings: list/get plus the mock record > process > replay transitions.
class RecordingEndpoint extends Endpoint {
  IRecordingService get _service => GetIt.instance<IRecordingService>();

  /// Platform-configured retention in days (30 demo / 90 cycle).
  Future<RecordingPolicy> retentionPolicy(Session session) =>
      _service.retentionPolicy(session);

  /// Recordings with optional session/status filter + paging.
  Future<RecordingListResponse> listRecordings(
    Session session, {
    String? sessionId,
    String? status,
    int pageNo = 1,
    int pageSize = 20,
  }) => _service.listRecordings(
    session,
    sessionId: sessionId,
    status: status,
    pageNo: pageNo,
    pageSize: pageSize,
  );

  /// A single recording by id.
  Future<Recording> getRecording(Session session, String id) =>
      _service.getRecording(session, id);

  /// Starts recording a live session (egress stubbed).
  Future<Recording> startRecording(Session session, String sessionId) =>
      _service.startRecording(session, sessionId);

  /// Stops the capture; the recording moves to `processing`.
  Future<Recording> stopRecording(Session session, String sessionId) =>
      _service.stopRecording(session, sessionId);

  /// Runs the processing job; on success the replay URL lands.
  Future<Recording> processRecording(Session session, String sessionId) =>
      _service.processRecording(session, sessionId);
}
