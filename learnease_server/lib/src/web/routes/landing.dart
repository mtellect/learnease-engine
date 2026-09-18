import 'package:learnease_server/src/cache_busting.dart';
import 'package:learnease_server/src/landing/landing.dart';
import 'package:learnease_server/src/web/widgets/landing_page.dart';
import 'package:serverpod/serverpod.dart';

/// Public landing route.
///
/// Mounted at `/` (reads the `agent`/`invite` query param) and at
/// `/invite/**` (reads the invite code from the path, e.g. `/invite/bright`).
/// Unknown codes fall back to the house brand — visitors are never stranded.
class LandingRoute extends WidgetRoute {
  LandingRoute() : super(cacheBustingConfig: cacheBustingConfig);
  @override
  Future<WebWidget> build(Session session, Request request) async {
    final uri = request.url;
    var code = uri.queryParameters['agent'] ?? uri.queryParameters['invite'];

    final segments = uri.pathSegments;
    if ((code == null || code.isEmpty) &&
        segments.length >= 2 &&
        segments[0].toLowerCase() == 'invite') {
      code = segments[1];
    }

    return LandingPageWidget(brand: resolveBrand(code));
  }
}
