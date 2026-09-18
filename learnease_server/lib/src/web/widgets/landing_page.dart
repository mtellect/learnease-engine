import 'package:learnease_server/src/landing/landing.dart';
import 'package:serverpod/serverpod.dart';

/// One landing-page segment (`web/templates/landing/<name>.html`).
class LandingSegmentWidget extends TemplateWidget {
  LandingSegmentWidget(String name, AgentBrand brand)
    : super(name: 'landing/$name', values: landingValues(brand));
}

/// Server-rendered public landing page, composed from per-section segments
/// under `web/templates/landing/` so each section lives in its own file.
/// Segment order here is the page order.
class LandingPageWidget extends ListWidget {
  static const List<String> segments = [
    '_top',
    'hero',
    'pillars',
    'steps',
    'cycle',
    'tutors',
    'academies',
    'trust',
    'faq',
    '_bottom',
  ];

  LandingPageWidget({required AgentBrand brand})
    : super(
        widgets: [
          for (final name in segments) LandingSegmentWidget(name, brand),
        ],
      );
}
