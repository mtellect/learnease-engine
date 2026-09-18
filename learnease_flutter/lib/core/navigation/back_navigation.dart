import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void onBackPressed(BuildContext context) async {
  final didPop = await context.router.maybePop();
  if (!didPop && kIsWeb) {
    await launchUrl(
      Uri.parse('/'),
      webOnlyWindowName: '_self',
    );
  }
}
