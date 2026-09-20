import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the queryable student collections.
///
/// Canned POC data must honour the query params (filter/sort/search/page) so
/// the client contract holds when persistence replaces the stub bodies.
///
/// The endpoint delegates to [IHomeService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Home endpoint student queries', (
    sessionBuilder,
    endpoints,
  ) {
    test('getStudentCourses derives summaries with progress', () async {
      final res = await endpoints.home.getStudentCourses(
        sessionBuilder,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'subject',
        ascending: true,
      );
      expect(res.items, isNotEmpty);
      expect(res.total, res.items.length);
      expect(res.hasMore, isFalse);
      for (final c in res.items) {
        expect(c.subject, isNotEmpty);
        expect(c.totalSessions, greaterThan(0));
        expect(
          c.progress,
          closeTo(c.completedSessions / c.totalSessions, 0.0001),
        );
      }
    });

    test('getStudentCourses honours search on subject and tutor', () async {
      final all = await endpoints.home.getStudentCourses(
        sessionBuilder,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'subject',
        ascending: true,
      );
      expect(all.items.length, greaterThan(1));

      final first = all.items.first;
      final filtered = await endpoints.home.getStudentCourses(
        sessionBuilder,
        search: first.subject.toLowerCase(),
        pageNo: 1,
        pageSize: 20,
        orderBy: 'subject',
        ascending: true,
      );
      expect(filtered.items, isNotEmpty);
      expect(
        filtered.items.every(
          (c) =>
              c.subject.toLowerCase().contains(first.subject.toLowerCase()) ||
              c.tutorName.toLowerCase().contains(first.subject.toLowerCase()),
        ),
        isTrue,
      );
    });

    test('getStudentCourses sorts and pages', () async {
      final asc = await endpoints.home.getStudentCourses(
        sessionBuilder,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'subject',
        ascending: true,
      );
      final desc = await endpoints.home.getStudentCourses(
        sessionBuilder,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'subject',
        ascending: false,
      );
      expect(desc.items.first.subject, asc.items.last.subject);

      final page = await endpoints.home.getStudentCourses(
        sessionBuilder,
        search: null,
        pageNo: 1,
        pageSize: 1,
        orderBy: 'subject',
        ascending: true,
      );
      expect(page.items.length, 1);
      expect(page.total, asc.total);
      expect(page.hasMore, page.total > 1);
    });
    test('getStudentTakeHomes returns counts over the full set', () async {
      final all = await endpoints.home.getStudentTakeHomes(
        sessionBuilder,
        status: null,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'dueDate',
        ascending: true,
      );
      expect(all.counts.total, greaterThan(0));
      expect(
        all.counts.total,
        all.counts.pending +
            all.counts.submitted +
            all.counts.graded +
            all.counts.late,
      );
      expect(all.counts.openCount, all.counts.pending + all.counts.late);

      // Filtering must NOT change the counts (chips stay correct).
      final pending = await endpoints.home.getStudentTakeHomes(
        sessionBuilder,
        status: 'pending',
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'dueDate',
        ascending: true,
      );
      expect(pending.counts.total, all.counts.total);
      expect(pending.items.every((t) => t.status.name == 'pending'), isTrue);
      expect(pending.total, all.counts.pending);
    });

    test('getStudentTakeHomes sorts by dueDate in both directions', () async {
      final asc = await endpoints.home.getStudentTakeHomes(
        sessionBuilder,
        status: null,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'dueDate',
        ascending: true,
      );
      final desc = await endpoints.home.getStudentTakeHomes(
        sessionBuilder,
        status: null,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'dueDate',
        ascending: false,
      );
      expect(
        desc.items.first.dueDate.isAfter(asc.items.first.dueDate),
        isTrue,
      );
    });

    test('getStudentSessions filters by status and day window', () async {
      final all = await endpoints.home.getStudentSessions(
        sessionBuilder,
        status: null,
        day: null,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'scheduledAt',
        ascending: true,
      );
      expect(all.items, isNotEmpty);

      final live = await endpoints.home.getStudentSessions(
        sessionBuilder,
        status: 'live',
        day: null,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'scheduledAt',
        ascending: true,
      );
      expect(live.items.every((s) => s.status.name == 'live'), isTrue);
      expect(live.total, lessThanOrEqualTo(all.total));

      final anymore = all.items.first.scheduledAt;
      final dayKey =
          '${anymore.year.toString().padLeft(4, '0')}-'
          '${anymore.month.toString().padLeft(2, '0')}-'
          '${anymore.day.toString().padLeft(2, '0')}';
      final dayFiltered = await endpoints.home.getStudentSessions(
        sessionBuilder,
        status: null,
        day: dayKey,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'scheduledAt',
        ascending: true,
      );
      expect(dayFiltered.items, isNotEmpty);
      expect(
        dayFiltered.items.every(
          (s) =>
              s.scheduledAt.year == anymore.year &&
              s.scheduledAt.month == anymore.month &&
              s.scheduledAt.day == anymore.day,
        ),
        isTrue,
      );
    });

    test('invalid sort key falls back to the default ordering', () async {
      final res = await endpoints.home.getStudentCourses(
        sessionBuilder,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'not-a-field',
        ascending: true,
      );
      expect(res.items, isNotEmpty);
    });
  });
}
