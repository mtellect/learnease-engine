import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the lesson recording pipeline (POC ch.6.4).
///
/// The endpoint delegates to [IRecordingService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot). Egress
/// is stubbed; these tests pin the record > process > replay transitions.
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Recording endpoint', (sessionBuilder, endpoints) {
    test('retentionPolicy returns the demo and cycle windows', () async {
      final policy = await endpoints.recording.retentionPolicy(sessionBuilder);
      expect(policy.demoRetentionDays, 30);
      expect(policy.cycleRetentionDays, 90);
    });

    test('listRecordings filters by status and pages', () async {
      final ready = await endpoints.recording.listRecordings(
        sessionBuilder,
        status: 'ready',
        pageNo: 1,
        pageSize: 20,
      );
      expect(ready.items, isNotEmpty);
      expect(
        ready.items.every((r) => r.status == RecordingStatus.ready),
        isTrue,
      );

      final page = await endpoints.recording.listRecordings(
        sessionBuilder,
        pageNo: 1,
        pageSize: 1,
      );
      expect(page.items.length, 1);
      expect(page.hasMore, page.total > 1);
    });

    test('start > stop > process walks a session to ready', () async {
      final started = await endpoints.recording.startRecording(
        sessionBuilder,
        'sess-900',
      );
      expect(started.sessionId, 'sess-900');
      expect(started.status, RecordingStatus.recording);
      expect(started.url, isNull);

      final stopped = await endpoints.recording.stopRecording(
        sessionBuilder,
        'sess-900',
      );
      expect(stopped.status, RecordingStatus.processing);

      final processed = await endpoints.recording.processRecording(
        sessionBuilder,
        'sess-900',
      );
      expect(processed.status, RecordingStatus.ready);
      expect(processed.url, contains('sess-900'));
      expect(processed.retentionUntil, isNotNull);

      final fetched = await endpoints.recording.getRecording(
        sessionBuilder,
        processed.id,
      );
      expect(fetched.status, RecordingStatus.ready);
    });

    test('failed recordings stay queryable without a replay url', () async {
      final failed = await endpoints.recording.listRecordings(
        sessionBuilder,
        status: 'failed',
        pageNo: 1,
        pageSize: 20,
      );
      expect(failed.items, isNotEmpty);
      expect(
        failed.items.every(
          (r) => r.status == RecordingStatus.failed && r.url == null,
        ),
        isTrue,
      );
    });
  });
}
