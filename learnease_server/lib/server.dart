import 'dart:io';

import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/core/startup/startup_service.dart';
import 'src/features/storage/services/file_storage_service.dart';
import 'src/generated/serverpod.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/landing.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Register services (GetIt).
  await StartupService.instance.register();

  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Initialize file storage (MinIO / S3 / local fallback).
  await FileStorageService.initialize(pod);

  // Serve all files in the web/static relative directory under /web.
  // These are used by the default web page.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app. Registered at both paths because the Flutter app is
  // served under /app (base-href /app/), so its bundled asset request
  // resolves to /app/assets/assets/config.json.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/app/assets/assets/config.json',
  );

  // Public landing page (static, SEO-friendly front door + attribution
  // capture). Invite links (/invite/<code> or ?agent=<code>) render the
  // joining agent's brand, falling back to the house brand.
  pod.webServer.addRoute(LandingRoute(), '/');
  pod.webServer.addRoute(LandingRoute(), '/invite/**');

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // Serve the flutter web app under /app (built with --base-href /app/).
    final flutterRoute = FlutterRoute(
      appDir,
      // If building the Flutter app with WASM, set the below parameter to
      // true and add the --wasm flag to the flutter build command.
      enableWasmHeaders: false,
    );
    pod.webServer.addRoute(flutterRoute, '/app');
  } else {
    // If the flutter web app has not been built, serve the build app page.
    final defaultRoute = StaticRoute.file(
      File(
        Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
      ),
    );

    pod.webServer.addMiddleware(
      FallbackMiddleware(
        fallback: defaultRoute,
        on: (response) => response.statusCode == 404,
      ).call,
      '/',
    );

    pod.webServer.addRoute(
      defaultRoute,
      '/**',
    );
  }

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();
}
