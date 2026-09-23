import 'package:get_it/get_it.dart';
import 'package:serverpod/serverpod.dart';

import 'package:learnease_server/src/core/startup/i_startup_service.dart';
import 'package:learnease_server/src/features/admin/services/admin_service.dart';
import 'package:learnease_server/src/features/admin/services/i_admin_service.dart';
import 'package:learnease_server/src/features/agent/services/agent_service.dart';
import 'package:learnease_server/src/features/agent/services/i_agent_service.dart';
import 'package:learnease_server/src/features/assessment/services/assessment_service.dart';
import 'package:learnease_server/src/features/assessment/services/i_assessment_service.dart';
import 'package:learnease_server/src/features/auth/services/authentication_service.dart';
import 'package:learnease_server/src/features/auth/services/i_authentication_service.dart';
import 'package:learnease_server/src/features/demo/services/demo_service.dart';
import 'package:learnease_server/src/features/demo/services/i_demo_service.dart';
import 'package:learnease_server/src/features/enrollment/services/enrollment_service.dart';
import 'package:learnease_server/src/features/enrollment/services/i_enrollment_service.dart';
import 'package:learnease_server/src/features/home/services/home_service.dart';
import 'package:learnease_server/src/features/home/services/i_home_service.dart';
import 'package:learnease_server/src/features/ledger/services/i_ledger_service.dart';
import 'package:learnease_server/src/features/ledger/services/ledger_service.dart';
import 'package:learnease_server/src/features/live/services/i_live_service.dart';
import 'package:learnease_server/src/features/live/services/live_service.dart';
import 'package:learnease_server/src/features/notification/services/i_notification_service.dart';
import 'package:learnease_server/src/features/notification/services/notification_service.dart';
import 'package:learnease_server/src/features/rating/services/i_rating_service.dart';
import 'package:learnease_server/src/features/rating/services/rating_service.dart';
import 'package:learnease_server/src/features/reporting/services/i_reporting_service.dart';
import 'package:learnease_server/src/features/reporting/services/reporting_service.dart';
import 'package:learnease_server/src/features/recording/services/i_recording_service.dart';
import 'package:learnease_server/src/features/recording/services/recording_service.dart';
import 'package:learnease_server/src/features/kyc/services/i_kyc_service.dart';
import 'package:learnease_server/src/features/kyc/services/kyc_service.dart';
import 'package:learnease_server/src/features/curriculum/services/i_curriculum_service.dart';
import 'package:learnease_server/src/features/curriculum/services/curriculum_service.dart';
import 'package:learnease_server/src/features/tutor/services/i_tutor_service.dart';
import 'package:learnease_server/src/features/tutor/services/tutor_service.dart';
import 'package:learnease_server/src/features/tutor_management/services/i_tutor_management_service.dart';
import 'package:learnease_server/src/features/tutor_management/services/tutor_management_service.dart';

final getIt = GetIt.instance;

/// Application bootstrap (dey_chop convention): service registration,
/// each guarded so repeated calls are safe (hot restart, tests).
class StartupService implements IStartUpService {
  StartupService._();
  static final StartupService instance = StartupService._();

  late Serverpod _pod;
  bool _initialized = false;

  @override
  Future<void> initialize(Serverpod pod) async {
    if (_initialized) return;
    _pod = pod;
    await registerRoutes();
    await registerFutureCalls();
    _initialized = true;
  }

  @override
  Future<void> register() async {
    await registerServices();
  }

  @override
  Future<void> registerServices() async {
    if (!getIt.isRegistered<IHomeService>()) {
      getIt.registerLazySingleton<IHomeService>(HomeService.new);
    }
    if (!getIt.isRegistered<ILiveService>()) {
      getIt.registerLazySingleton<ILiveService>(LiveService.new);
    }
    if (!getIt.isRegistered<IDemoService>()) {
      getIt.registerLazySingleton<IDemoService>(DemoService.new);
    }
    if (!getIt.isRegistered<ITutorService>()) {
      getIt.registerLazySingleton<ITutorService>(TutorService.new);
    }
    if (!getIt.isRegistered<IAgentService>()) {
      getIt.registerLazySingleton<IAgentService>(AgentService.new);
    }
    if (!getIt.isRegistered<IAuthenticationService>()) {
      getIt.registerLazySingleton<IAuthenticationService>(
        AuthenticationService.new,
      );
    }
    if (!getIt.isRegistered<IEnrollmentService>()) {
      getIt.registerLazySingleton<IEnrollmentService>(
        () => EnrollmentService(getIt<INotificationService>()),
      );
    }
    if (!getIt.isRegistered<ILedgerService>()) {
      getIt.registerLazySingleton<ILedgerService>(LedgerService.new);
    }
    if (!getIt.isRegistered<IAdminService>()) {
      getIt.registerLazySingleton<IAdminService>(
        () => AdminService(getIt<ITutorManagementService>()),
      );
    }
    if (!getIt.isRegistered<INotificationService>()) {
      getIt.registerLazySingleton<INotificationService>(
        NotificationService.new,
      );
    }
    if (!getIt.isRegistered<ITutorManagementService>()) {
      getIt.registerLazySingleton<ITutorManagementService>(
        () => TutorManagementService(
          getIt<ILedgerService>(),
          getIt<INotificationService>(),
        ),
      );
    }
    if (!getIt.isRegistered<IAssessmentService>()) {
      getIt.registerLazySingleton<IAssessmentService>(
        () => AssessmentService(getIt<IEnrollmentService>()),
      );
    }
    if (!getIt.isRegistered<IRatingService>()) {
      getIt.registerLazySingleton<IRatingService>(RatingService.new);
    }
    if (!getIt.isRegistered<IRecordingService>()) {
      getIt.registerLazySingleton<IRecordingService>(RecordingService.new);
    }
    if (!getIt.isRegistered<IReportingService>()) {
      getIt.registerLazySingleton<IReportingService>(
        () => ReportingService(
          getIt<IHomeService>(),
          getIt<IEnrollmentService>(),
          getIt<ILedgerService>(),
          getIt<ITutorManagementService>(),
          getIt<IAssessmentService>(),
          getIt<IAdminService>(),
        ),
      );
    }
    if (!getIt.isRegistered<IKycService>()) {
      getIt.registerLazySingleton<IKycService>(KycService.new);
    }
    if (!getIt.isRegistered<ICurriculumService>()) {
      getIt.registerLazySingleton<ICurriculumService>(CurriculumService.new);
    }
  }

  @override
  Future<void> registerRoutes() async {
    // TODO: add routes when needed
  }

  @override
  Future<void> registerFutureCalls() async {
    // TODO: add future calls when needed
  }
}
