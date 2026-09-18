import 'dart:io';

import 'package:learnease_server/src/landing/landing.dart';
import 'package:learnease_server/src/web/widgets/landing_page.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  group('resolveBrand (spec 3.1, Q30-Q32)', () {
    test('no code resolves to the house brand', () {
      for (final code in [null, '', '   ']) {
        final brand = resolveBrand(code);
        expect(brand.isHouse, isTrue, reason: 'code: $code');
        expect(brand.name, 'Learnease');
      }
    });

    test('known invite code resolves to the agent brand', () {
      final brand = resolveBrand('bright');
      expect(brand.isHouse, isFalse);
      expect(brand.name, 'Bright Academy');
    });

    test('lookup is case-insensitive and trimmed', () {
      expect(resolveBrand('  BRIGHT ').name, 'Bright Academy');
    });

    test('unknown code falls back to house, never stranded', () {
      final brand = resolveBrand('no-such-agent');
      expect(brand.isHouse, isTrue);
      expect(brand.name, 'Learnease');
    });
  });

  group('resolveAttribution (Q31, 30-day override)', () {
    final now = DateTime.utc(2026, 9, 18);

    test('no invite means organic attached to house', () {
      const attribution = Attribution(
        acquiredVia: AcquiredVia.organic,
        owningAgentId: 'house',
      );
      final resolved = resolveAttribution(now: now);
      expect(resolved.acquiredVia, attribution.acquiredVia);
      expect(resolved.owningAgentId, attribution.owningAgentId);
      expect(resolved.inviteCode, isNull);
    });

    test('fresh invite (just clicked) wins', () {
      final resolved = resolveAttribution(inviteCode: 'bright', now: now);
      expect(resolved.acquiredVia, AcquiredVia.invite);
      expect(resolved.owningAgentId, 'agent:bright');
      expect(resolved.inviteCode, 'bright');
    });

    test('invite captured 29 days ago still wins', () {
      final resolved = resolveAttribution(
        inviteCode: 'bright',
        capturedAt: now.subtract(const Duration(days: 29)),
        now: now,
      );
      expect(resolved.acquiredVia, AcquiredVia.invite);
    });

    test('invite captured 31 days ago falls back to organic', () {
      final resolved = resolveAttribution(
        inviteCode: 'bright',
        capturedAt: now.subtract(const Duration(days: 31)),
        now: now,
      );
      expect(resolved.acquiredVia, AcquiredVia.organic);
      expect(resolved.owningAgentId, 'house');
    });

    test('future capture timestamp is treated as organic', () {
      final resolved = resolveAttribution(
        inviteCode: 'bright',
        capturedAt: now.add(const Duration(days: 1)),
        now: now,
      );
      expect(resolved.acquiredVia, AcquiredVia.organic);
    });
  });

  group('landingValues', () {
    test('house brand carries no invite banner', () {
      final values = landingValues(houseBrand);
      expect(values['brandName'], 'Learnease');
      expect(values['inviteCode'], isEmpty);
      expect(values['inviteBanner'], isEmpty);
    });

    test('agent brand carries code + banner naming the agent', () {
      final values = landingValues(resolveBrand('bright'));
      expect(values['inviteCode'], 'bright');
      expect(values['inviteBanner'], contains('Bright Academy'));
      expect(values['inviteBanner'], contains('invite-mark'));
    });
  });

  group('landing template segments', () {
    late Map<String, String> segments;

    setUpAll(() async {
      segments = {
        for (final name in LandingPageWidget.segments)
          name: await File('web/templates/landing/$name.html').readAsString(),
      };
      await templates.loadAll(Directory('web/templates'));
    });

    tearDownAll(() => templates.clear());

    test('every segment file exists', () {
      expect(segments, hasLength(LandingPageWidget.segments.length));
      for (final content in segments.values) {
        expect(content.trim(), isNotEmpty);
      }
    });

    test('segments bind every landing value', () {
      final all = segments.values.join('\n');
      for (final token in [
        '{{brandName}}',
        '{{brandTagline}}',
        '{{{inviteBanner}}}',
      ]) {
        expect(all, contains(token));
      }
    });

    test('all three phase-0 CTAs link into the app funnel', () {
      final all = segments.values.join('\n');
      for (final href in [
        '/app/#/demo',
        '/app/#/join/tutor',
        '/app/#/join/agent',
      ]) {
        expect(all, contains(href));
      }
    });

    test('no prices are published (Q34 confidential)', () {
      for (final entry in segments.entries) {
        expect(entry.value, isNot(contains('\$')), reason: entry.key);
      }
    });

    test('house render contains house brand, no invite banner', () {
      final html = LandingPageWidget(brand: houseBrand).render();
      expect(html, contains('Learnease'));
      expect(html, contains('Book free demo'));
      expect(html, isNot(contains('invite-banner" role="note"')));
    });

    test('agent render contains agent brand + invite banner', () {
      final html = LandingPageWidget(
        brand: resolveBrand('bright'),
      ).render();
      expect(html, contains('Bright Academy'));
      expect(html, contains('You were invited by'));
    });

    test('segments render in page order', () {
      final html = LandingPageWidget(brand: houseBrand).render();
      final hero = html.indexOf('class="hero"');
      final steps = html.indexOf('id="how-it-works"');
      final faq = html.indexOf('id="faq"');
      final footer = html.indexOf('class="site-footer"');
      expect(hero, isNot(-1));
      expect(steps, greaterThan(hero));
      expect(faq, greaterThan(steps));
      expect(footer, greaterThan(faq));
    });
  });
}
