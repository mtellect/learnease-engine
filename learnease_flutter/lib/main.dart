import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:learnease_flutter/features/authentication/providers/authentication_provider.dart';
import 'package:learnease_flutter/features/enrollment/providers/enrollment_provider.dart';
import 'package:learnease_flutter/features/homepage/providers/agent/agent_home_provider.dart';
import 'package:learnease_flutter/features/notification/providers/notification_provider.dart';
import 'package:learnease_flutter/features/tutor_management/providers/tutor_management_provider.dart';
import 'package:learnease_flutter/features/assessment/providers/assessment_provider.dart';
import 'package:learnease_flutter/features/rating/providers/rating_provider.dart';
import 'package:learnease_flutter/features/ledger/providers/ledger_provider.dart';
import 'package:learnease_flutter/features/homepage/providers/student/student_home_provider.dart';
import 'package:learnease_flutter/features/homepage/providers/tutor/tutor_home_provider.dart';
import 'package:learnease_flutter/features/homepage/providers/reports_provider.dart';
import 'package:learnease_flutter/features/kyc/providers/kyc_provider.dart';
import 'package:learnease_flutter/features/curriculum/providers/curriculum_provider.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:provider/provider.dart';

import 'core/navigation/app_router.dart';
import 'core/startup/startup_service.dart';
import 'core/resources/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize the WebRTC plugin once (no-op on web). Safe when the app runs
  // with the mock room adapter — the SDK is only used when USE_LIVEKIT=true.
  await LiveKitClient.initialize();
  // Path URLs (no hash): /demo resolves directly in debug, and /app/demo
  // in the production serving (base-href /app/).
  usePathUrlStrategy();
  await StartUpService.instance.initializeApp();
  // If a previous login's token is stored, the server resolves who it
  // belongs to and the AuthenticationGuard lets the home shell through.
  await getIt<AuthenticationProvider>().restoreSession();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Served under /app (base-href /app/). The public landing page lives
    // at / (server-rendered). Routes are declared in core/navigation.
    // Flow-scoped providers (e.g. the demo wizard) are provided by their
    // shell pages, not here, so each journey starts from fresh state.
    // (Reintroduce MultiProvider here when the first app-wide provider lands.)

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: getIt<AuthenticationProvider>()),
        ChangeNotifierProvider.value(value: getIt<NotificationProvider>()),
        ChangeNotifierProvider.value(value: getIt<StudentHomeProvider>()),
        ChangeNotifierProvider.value(value: getIt<TutorHomeProvider>()),
        ChangeNotifierProvider.value(value: getIt<AgentHomeProvider>()),
        ChangeNotifierProvider.value(value: getIt<EnrollmentProvider>()),
        ChangeNotifierProvider.value(value: getIt<TutorManagementProvider>()),
        ChangeNotifierProvider.value(value: getIt<AssessmentProvider>()),
        ChangeNotifierProvider.value(value: getIt<RatingProvider>()),
        ChangeNotifierProvider.value(value: getIt<LedgerProvider>()),
        ChangeNotifierProvider.value(value: getIt<ReportsProvider>()),
        ChangeNotifierProvider.value(value: getIt<KycProvider>()),
        ChangeNotifierProvider.value(value: getIt<CurriculumProvider>()),
      ],
      child: MaterialApp.router(
        title: 'Learnease',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ThemeMode.system,
        routerConfig: getIt<AppRouter>().config(),
      ),
    );
  }
}
