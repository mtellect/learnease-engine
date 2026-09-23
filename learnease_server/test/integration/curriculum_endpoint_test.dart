import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for curriculum topics + plans (POC ch.11).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Curriculum endpoint', (sessionBuilder, endpoints) {
    test('Nigerian maths has topics', () async {
      final topics = await endpoints.curriculum.getTopics(
        sessionBuilder,
        'maths',
        CurriculumTrack.nigerian,
      );
      expect(topics, isNotEmpty);
      expect(topics.first.name, isNotEmpty);
    });

    test('Cambridge maths has topics distinct from Nigerian', () async {
      final ng = await endpoints.curriculum.getTopics(
        sessionBuilder,
        'maths',
        CurriculumTrack.nigerian,
      );
      final cm = await endpoints.curriculum.getTopics(
        sessionBuilder,
        'maths',
        CurriculumTrack.cambridge,
      );
      expect(ng.first.name, isNot(cm.first.name));
    });

    test('US maths has topics', () async {
      final topics = await endpoints.curriculum.getTopics(
        sessionBuilder,
        'maths',
        CurriculumTrack.us,
      );
      expect(topics, isNotEmpty);
      expect(
        topics.any(
          (t) => t.name.contains('Common Core') || t.name.contains('Number'),
        ),
        isTrue,
      );
    });

    test('Australian maths has topics', () async {
      final topics = await endpoints.curriculum.getTopics(
        sessionBuilder,
        'maths',
        CurriculumTrack.australian,
      );
      expect(topics, isNotEmpty);
    });

    test('getTopicTree returns hierarchical nodes', () async {
      final tree = await endpoints.curriculum.getTopicTree(
        sessionBuilder,
        'maths',
        CurriculumTrack.nigerian,
      );
      expect(tree, isNotEmpty);
      // Root nodes have no parent.
      for (final node in tree) {
        expect(node.topic.parentTopicId, isNull);
      }
      // Some root nodes should have children.
      expect(tree.any((n) => n.children.isNotEmpty), isTrue);
    });

    test('all three subjects have topics for every track', () async {
      for (final track in CurriculumTrack.values) {
        for (final subject in ['maths', 'english', 'science']) {
          final topics = await endpoints.curriculum.getTopics(
            sessionBuilder,
            subject,
            track,
          );
          expect(
            topics,
            isNotEmpty,
            reason: '$track/$subject should have topics',
          );
        }
      }
    });

    test('createPlan round-trips', () async {
      final plan = await endpoints.curriculum.createPlan(
        sessionBuilder,
        'cycle-1',
        'sl-1',
        'maths',
        CurriculumTrack.nigerian,
        ['nm-number', 'nm-algebra'],
        {0: 'nm-number', 1: 'nm-algebra'},
      );

      expect(plan.id, isNotEmpty);
      expect(plan.subjectCode, 'maths');
      expect(plan.topicIds, hasLength(2));

      final fetched = await endpoints.curriculum.getPlan(
        sessionBuilder,
        'cycle-1',
        'sl-1',
      );
      expect(fetched, isNotNull);
      expect(fetched!.id, plan.id);
    });
  });
}
