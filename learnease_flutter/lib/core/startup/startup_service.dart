import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:get_it/get_it.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/core/navigation/app_router.dart';
import 'package:learnease_flutter/core/services/i_storage_service.dart';
import 'package:learnease_flutter/core/services/storage_service.dart';
import 'package:learnease_flutter/features/curriculum/services/i_curriculum_service.dart';
import 'package:learnease_flutter/features/curriculum/services/curriculum_service.dart';
import 'package:learnease_flutter/features/curriculum/providers/curriculum_provider.dart';
import 'package:learnease_flutter/features/onboarding/providers/demo/demo_wizard_provider.dart';
import 'package:learnease_flutter/features/onboarding/providers/tutor/tutor_wizard_provider.dart';
import 'package:learnease_flutter/features/onboarding/providers/agent/agent_wizard_provider.dart';
import 'package:learnease_flutter/features/onboarding/services/demo_service.dart';
import 'package:learnease_flutter/features/onboarding/services/tutor_join_service.dart';
import 'package:learnease_flutter/features/onboarding/services/agent_join_service.dart';
import 'package:learnease_flutter/features/authentication/services/authentication_service.dart';
import 'package:learnease_flutter/features/authentication/providers/authentication_provider.dart';
import 'package:learnease_flutter/features/enrollment/services/enrollment_service.dart';
import 'package:learnease_flutter/features/enrollment/providers/enrollment_provider.dart';
import 'package:learnease_flutter/features/assessment/services/assessment_service.dart';
import 'package:learnease_flutter/features/assessment/providers/assessment_provider.dart';
import 'package:learnease_flutter/features/rating/services/rating_service.dart';
import 'package:learnease_flutter/features/rating/providers/rating_provider.dart';
import 'package:learnease_flutter/features/notification/services/notification_service.dart';
import 'package:learnease_flutter/features/notification/providers/notification_provider.dart';
import 'package:learnease_flutter/features/ledger/services/ledger_service.dart';
import 'package:learnease_flutter/features/ledger/providers/ledger_provider.dart';
import 'package:learnease_flutter/features/tutor_management/services/tutor_management_service.dart';
import 'package:learnease_flutter/features/tutor_management/providers/tutor_management_provider.dart';
import 'package:learnease_flutter/features/homepage/services/home_service.dart';
import 'package:learnease_flutter/features/homepage/services/reporting_service.dart';
import 'package:learnease_flutter/features/homepage/providers/reports_provider.dart';
import 'package:learnease_flutter/features/homepage/services/admin_service.dart';
import 'package:learnease_flutter/features/homepage/providers/admin/admin_provider.dart';
import 'package:learnease_flutter/features/whiteboard/services/room_service.dart';
import 'package:learnease_flutter/features/whiteboard/services/livekit_room_adapter.dart';
import 'package:learnease_flutter/features/whiteboard/services/mock_room_adapter.dart';
import 'package:learnease_flutter/features/homepage/providers/student/student_home_provider.dart';
import 'package:learnease_flutter/features/homepage/providers/tutor/tutor_home_provider.dart';
import 'package:learnease_flutter/features/homepage/providers/agent/agent_home_provider.dart';
import 'package:learnease_flutter/features/kyc/services/kyc_service.dart';
import 'package:learnease_flutter/features/kyc/services/i_kyc_service.dart';
import 'package:learnease_flutter/features/kyc/providers/kyc_provider.dart';
import 'package:livekit_client/livekit_client.dart';

import 'package:serverpod_flutter/serverpod_flutter.dart';
import '../services/i_localdb_service.dart';
import '../services/localdb_service.dart';
import 'i_startup_service.dart';

final getIt = GetIt.instance;

/// Application bootstrap (dey_chop convention): network → services →
/// controllers, each guarded so repeated calls are safe (hot restart,
/// tests). Call [initializeApp] once from `main()`.
class StartUpService implements IStartUpService {
  StartUpService._();
  static final StartUpService instance = StartUpService._();

  @override
  Future<void> registerRoutes() async {
    // Path URLs (no hash): /demo resolves directly in debug, and /app/demo
    // in the production serving (base-href /app/).
    usePathUrlStrategy();

    getIt.registerLazySingleton<AppRouter>(
      () => AppRouter(),
    );
  }

  @override
  Future<void> registerNetwork() async {
    if (!getIt.isRegistered<Client>()) {
      final serverUrl = await getServerUrl();
      final client = Client(serverUrl)
        ..connectivityMonitor = FlutterConnectivityMonitor();
      getIt.registerSingleton<Client>(client);
    }
  }

  @override
  Future<void> registerServices() async {
    if (!getIt.isRegistered<IDemoService>()) {
      getIt.registerLazySingleton<IDemoService>(
        () => DemoService(demo: getIt<Client>().demo),
      );
    }
    if (!getIt.isRegistered<ITutorJoinService>()) {
      getIt.registerLazySingleton<ITutorJoinService>(
        () => TutorJoinService(tutor: getIt<Client>().tutor),
      );
    }
    if (!getIt.isRegistered<IAgentJoinService>()) {
      getIt.registerLazySingleton<IAgentJoinService>(
        () => AgentJoinService(agent: getIt<Client>().agent),
      );
    }
    if (!getIt.isRegistered<IAuthenticationService>()) {
      getIt.registerLazySingleton<IAuthenticationService>(
        () => AuthenticationService(auth: getIt<Client>().authentication),
      );
    }
    if (!getIt.isRegistered<IHomeService>()) {
      getIt.registerLazySingleton<IHomeService>(
        () => HomeService(home: getIt<Client>().home),
      );
    }
    if (!getIt.isRegistered<IRoomAdapter>()) {
      getIt.registerLazySingleton<IRoomAdapter>(() {
        // Transport seam, chosen once here:
        //  - MockRoomAdapter (default): scripted room, zero RTC, so the app
        //    runs without LiveKit.
        //  - LiveKitRoomAdapter: real SDK, wired to the `live` endpoint's
        //    admin mute/remove. Opt in with `--dart-define=USE_LIVEKIT=true`.
        if (const bool.fromEnvironment('USE_LIVEKIT')) {
          final live = getIt<Client>().live;
          return LiveKitRoomAdapter(
            onMute: (roomName, identity) =>
                live.muteParticipant(roomName, identity),
            onRemove: (roomName, identity) =>
                live.removeParticipant(roomName, identity),
          );
        }
        return MockRoomAdapter();
      });
    }
    if (!getIt.isRegistered<IRoomService>()) {
      getIt.registerLazySingleton<IRoomService>(
        () => RoomService(
          live: getIt<Client>().live,
          adapter: getIt<IRoomAdapter>(),
        ),
      );
    }
    if (!getIt.isRegistered<IEnrollmentService>()) {
      getIt.registerLazySingleton<IEnrollmentService>(
        () => EnrollmentService(enrollment: getIt<Client>().enrollment),
      );
    }
    if (!getIt.isRegistered<ITutorManagementService>()) {
      getIt.registerLazySingleton<ITutorManagementService>(
        () => TutorManagementService(
          tutorManagement: getIt<Client>().tutorManagement,
        ),
      );
    }
    if (!getIt.isRegistered<IAssessmentService>()) {
      getIt.registerLazySingleton<IAssessmentService>(
        () => AssessmentService(assessment: getIt<Client>().assessment),
      );
    }
    if (!getIt.isRegistered<IRatingService>()) {
      getIt.registerLazySingleton<IRatingService>(
        () => RatingService(rating: getIt<Client>().rating),
      );
    }
    if (!getIt.isRegistered<ILedgerService>()) {
      getIt.registerLazySingleton<ILedgerService>(
        () => LedgerService(ledger: getIt<Client>().ledger),
      );
    }
    if (!getIt.isRegistered<IAdminService>()) {
      getIt.registerLazySingleton<IAdminService>(
        () => AdminService(admin: getIt<Client>().admin),
      );
    }
    if (!getIt.isRegistered<INotificationService>()) {
      getIt.registerLazySingleton<INotificationService>(
        () => NotificationService(
          notification: getIt<Client>().notification,
        ),
      );
    }
    if (!getIt.isRegistered<IKycService>()) {
      getIt.registerLazySingleton<IKycService>(
        () => KycService(kyc: getIt<Client>().kyc),
      );
    }
    if (!getIt.isRegistered<IStorageService>()) {
      getIt.registerLazySingleton<IStorageService>(
        () => StorageService(storage: getIt<Client>().storage),
      );
    }
    if (!getIt.isRegistered<ICurriculumService>()) {
      getIt.registerLazySingleton<ICurriculumService>(
        () => CurriculumService(curriculum: getIt<Client>().curriculum),
      );
    }
    // Local persistence (auth token, etc.) — eager: init() is async, so the
    // store is opened here and the service is registered ready to use.
    if (!getIt.isRegistered<ILocaldbService>()) {
      final localdb = LocaldbService();
      await localdb.init();
      getIt.registerSingleton<ILocaldbService>(localdb);
    }
  }

  @override
  Future<void> registerControllers() async {
    if (!getIt.isRegistered<DemoWizardProvider>()) {
      getIt.registerLazySingleton<DemoWizardProvider>(
        () => DemoWizardProvider(getIt<IDemoService>()),
      );
    }
    if (!getIt.isRegistered<TutorWizardProvider>()) {
      getIt.registerLazySingleton<TutorWizardProvider>(
        () => TutorWizardProvider(getIt<ITutorJoinService>()),
      );
    }
    if (!getIt.isRegistered<AgentWizardProvider>()) {
      getIt.registerLazySingleton<AgentWizardProvider>(
        () => AgentWizardProvider(getIt<IAgentJoinService>()),
      );
    }
    if (!getIt.isRegistered<AuthenticationProvider>()) {
      getIt.registerLazySingleton<AuthenticationProvider>(
        () => AuthenticationProvider(
          authenticationService: getIt<IAuthenticationService>(),
          localdbService: getIt<ILocaldbService>(),
        ),
      );
    }
    if (!getIt.isRegistered<StudentHomeProvider>()) {
      getIt.registerLazySingleton<StudentHomeProvider>(
        () => StudentHomeProvider(getIt<IHomeService>()),
      );
    }
    if (!getIt.isRegistered<TutorHomeProvider>()) {
      getIt.registerLazySingleton<TutorHomeProvider>(
        () => TutorHomeProvider(getIt<IHomeService>()),
      );
    }
    if (!getIt.isRegistered<AgentHomeProvider>()) {
      getIt.registerLazySingleton<AgentHomeProvider>(
        () => AgentHomeProvider(getIt<IHomeService>()),
      );
    }
    if (!getIt.isRegistered<EnrollmentProvider>()) {
      getIt.registerLazySingleton<EnrollmentProvider>(
        () => EnrollmentProvider(getIt<IEnrollmentService>()),
      );
    }
    if (!getIt.isRegistered<TutorManagementProvider>()) {
      getIt.registerLazySingleton<TutorManagementProvider>(
        () => TutorManagementProvider(getIt<ITutorManagementService>()),
      );
    }
    if (!getIt.isRegistered<AssessmentProvider>()) {
      getIt.registerLazySingleton<AssessmentProvider>(
        () => AssessmentProvider(getIt<IAssessmentService>()),
      );
    }
    if (!getIt.isRegistered<RatingProvider>()) {
      getIt.registerLazySingleton<RatingProvider>(
        () => RatingProvider(getIt<IRatingService>()),
      );
    }
    if (!getIt.isRegistered<LedgerProvider>()) {
      getIt.registerLazySingleton<LedgerProvider>(
        () => LedgerProvider(getIt<ILedgerService>()),
      );
    }
    if (!getIt.isRegistered<IReportingService>()) {
      getIt.registerLazySingleton<IReportingService>(
        () => ReportingService(reporting: getIt<Client>().reporting),
      );
    }
    if (!getIt.isRegistered<ReportsProvider>()) {
      getIt.registerLazySingleton<ReportsProvider>(
        () => ReportsProvider(
          getIt<IReportingService>(),
          getIt<AuthenticationProvider>(),
        ),
      );
    }
    if (!getIt.isRegistered<NotificationProvider>()) {
      getIt.registerLazySingleton<NotificationProvider>(
        () => NotificationProvider(getIt<INotificationService>()),
      );
    }
    if (!getIt.isRegistered<AdminProvider>()) {
      getIt.registerLazySingleton<AdminProvider>(
        () => AdminProvider(getIt<IAdminService>()),
      );
    }

    if (!getIt.isRegistered<KycProvider>()) {
      getIt.registerLazySingleton<KycProvider>(
        () => KycProvider(
          auth: getIt<AuthenticationProvider>(),
          kycService: getIt<IKycService>(),
          storageService: getIt<IStorageService>(),
        ),
      );
    }
    if (!getIt.isRegistered<CurriculumProvider>()) {
      getIt.registerLazySingleton<CurriculumProvider>(
        () => CurriculumProvider(getIt<ICurriculumService>()),
      );
    }
    // RoomProvider is per-session (created by the whiteboard shell with its
    // sessionId), so it is NOT a get_it singleton.
  }

  @override
  Future<void> initializeApp() async {
    // Initialize the WebRTC plugin once (no-op on web). Safe when the app runs
    // with the mock room adapter — the SDK is only used when USE_LIVEKIT=true.
    await LiveKitClient.initialize();

    await registerRoutes();
    await registerNetwork();
    await registerServices();
    await registerControllers();

    // If a previous login's token is stored, the server resolves who it
    // belongs to and the AuthenticationGuard lets the home shell through.
    await getIt<AuthenticationProvider>().restoreSession();
  }

  /// Test-only: clears all registrations between tests.
  Future<void> resetForTests() => getIt.reset();
}
