import 'package:auto_route/auto_route.dart';
import 'package:learnease_flutter/core/navigation/app_router.gr.dart';
import 'package:learnease_flutter/core/navigation/authentication_guard.dart';

export 'app_router.gr.dart';

part 'app_route_paths.dart';
part 'custom_routes.dart';

/// App router (auto_route, dey_chop convention).
@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    // Home shell with role-based children — requires a signed-in session.
    TransitionRoute.fadeIn(
      page: HomeShellRoute.page,
      path: AppRoutePath.home.path,
      initial: true,
      guards: [AuthenticationGuard()],
      children: [
        // Student shell + children
        TransitionRoute.fadeIn(
          page: StudentHomeRoute.page,
          path: AppRoutePath.homeStudent.path,
          children: [
            TransitionRoute.fadeIn(
              page: StudentTodayRoute.page,
              path: AppRoutePath.homeStudentToday.path,
              initial: true,
            ),
            // Courses tab: list + cycle detail (nested tabs, nav stays).
            TransitionRoute.fadeIn(
              page: StudentCoursesShellRoute.page,
              path: AppRoutePath.homeStudentCourses.path,
              children: [
                TransitionRoute.fadeIn(
                  page: StudentCoursesRoute.page,
                  path: '',
                  initial: true,
                ),
                TransitionRoute.fadeIn(
                  page: CourseCycleDetailRoute.page,
                  path: AppRoutePath.homeStudentCycle.path,
                ),
              ],
            ),
            // Homework tab: list + take-home detail (nested tabs, nav stays).
            TransitionRoute.fadeIn(
              page: StudentHomeworkShellRoute.page,
              path: AppRoutePath.homeStudentHomework.path,
              children: [
                TransitionRoute.fadeIn(
                  page: StudentHomeworkRoute.page,
                  path: '',
                  initial: true,
                ),
                TransitionRoute.fadeIn(
                  page: StudentTakeHomeDetailRoute.page,
                  path: AppRoutePath.homeStudentTakeHome.path,
                ),
              ],
            ),
            // Progress tab (parent report)
            TransitionRoute.fadeIn(
              page: StudentProgressRoute.page,
              path: AppRoutePath.homeStudentProgress.path,
            ),
            // Curriculum
            TransitionRoute.fadeIn(
              page: StudentCurriculumRoute.page,
              path: AppRoutePath.homeStudentCurriculum.path,
            ),
            // Settings
            ...sharedSettingsRoutes,
          ],
        ),
        // Tutor shell + children
        TransitionRoute.fadeIn(
          page: TutorHomeRoute.page,
          path: AppRoutePath.homeTutor.path,
          children: [
            TransitionRoute.fadeIn(
              page: TutorScheduleRoute.page,
              path: AppRoutePath.homeTutorSchedule.path,
              initial: true,
            ),
            TransitionRoute.fadeIn(
              page: TutorClassesRoute.page,
              path: AppRoutePath.homeTutorClasses.path,
            ),
            TransitionRoute.fadeIn(
              page: TutorEarningsRoute.page,
              path: AppRoutePath.homeTutorEarnings.path,
            ),
            TransitionRoute.fadeIn(
              page: TutorOffersRoute.page,
              path: AppRoutePath.homeTutorOffers.path,
            ),
            TransitionRoute.fadeIn(
              page: TutorStudentsRoute.page,
              path: AppRoutePath.homeTutorStudents.path,
            ),
            TransitionRoute.fadeIn(
              page: TutorGradingRoute.page,
              path: AppRoutePath.homeTutorGrading.path,
            ),
            TransitionRoute.fadeIn(
              page: TutorReportsRoute.page,
              path: AppRoutePath.homeTutorReports.path,
            ),
            // Curriculum
            TransitionRoute.fadeIn(
              page: TutorCurriculumRoute.page,
              path: AppRoutePath.homeTutorCurriculum.path,
            ),
            // Settings
            ...sharedSettingsRoutes,
          ],
        ),
        // Agent shell + children
        TransitionRoute.fadeIn(
          page: AgentHomeRoute.page,
          path: AppRoutePath.homeAgent.path,
          children: [
            TransitionRoute.fadeIn(
              page: AgentLeadsRoute.page,
              path: AppRoutePath.homeAgentLeads.path,
              initial: true,
            ),
            TransitionRoute.fadeIn(
              page: AgentEnrollmentsRoute.page,
              path: AppRoutePath.homeAgentEnrollments.path,
            ),
            TransitionRoute.fadeIn(
              page: AgentTutorsRoute.page,
              path: AppRoutePath.homeAgentTutors.path,
            ),
            // Payments tab: revenue + ledger (nested tabs, nav stays).
            TransitionRoute.fadeIn(
              page: AgentPaymentsShellRoute.page,
              path: AppRoutePath.homeAgentPayments.path,
              children: [
                TransitionRoute.fadeIn(
                  page: AgentPaymentsRoute.page,
                  path: '',
                  initial: true,
                ),
                TransitionRoute.fadeIn(
                  page: LedgerRoute.page,
                  path: AppRoutePath.homeAgentLedger.path,
                ),
              ],
            ),
            TransitionRoute.fadeIn(
              page: AgentPayoutsRoute.page,
              path: AppRoutePath.homeAgentPayouts.path,
            ),
            TransitionRoute.fadeIn(
              page: AgentReportsRoute.page,
              path: AppRoutePath.homeAgentReports.path,
            ),
            // Curriculum
            TransitionRoute.fadeIn(
              page: AgentCurriculumRoute.page,
              path: AppRoutePath.homeAgentCurriculum.path,
            ),
            // Settings
            ...sharedSettingsRoutes,
          ],
        ),
        // Admin (flat, no settings yet)
        TransitionRoute.fadeIn(
          page: AdminHomeRoute.page,
          path: AppRoutePath.homeAdmin.path,
          children: [
            TransitionRoute.fadeIn(
              page: PlatformReportsRoute.page,
              path: AppRoutePath.homeAdminReports.path,
            ),
            TransitionRoute.fadeIn(
              page: AdminCurriculumRoute.page,
              path: AppRoutePath.homeAdminCurriculum.path,
            ),
          ],
        ),
      ],
    ),
    // Live class shell + children
    TransitionRoute.fadeIn(
      page: WhiteboardShellRoute.page,
      path: AppRoutePath.classSession.path,
      children: [
        TransitionRoute.fadeIn(
          page: WhiteboardRoomRoute.page,
          path: AppRoutePath.classRoom.path,
          initial: true,
        ),
        TransitionRoute.fadeIn(
          page: WhiteboardBoardRoute.page,
          path: AppRoutePath.classBoard.path,
        ),
        TransitionRoute.fadeIn(
          page: WhiteboardChatRoute.page,
          path: AppRoutePath.classChat.path,
        ),
        TransitionRoute.fadeIn(
          page: WhiteboardTakeHomeRoute.page,
          path: AppRoutePath.classTakeHome.path,
        ),
      ],
    ),
    // Demo wizard shell + children
    TransitionRoute.fadeIn(
      page: DemoWizardShellRoute.page,
      path: AppRoutePath.demo.path,
      children: [
        TransitionRoute.fadeIn(
          page: ChildSubjectRoute.page,
          path: '',
          initial: true,
        ),
        TransitionRoute.fadeIn(
          page: TutorPickRoute.page,
          path: AppRoutePath.demoTutor.path,
        ),
        TransitionRoute.fadeIn(
          page: SlotRoute.page,
          path: AppRoutePath.demoSlot.path,
        ),
        TransitionRoute.fadeIn(
          page: ConfirmDemoRoute.page,
          path: AppRoutePath.demoConfirm.path,
        ),
      ],
    ),
    TransitionRoute.fadeIn(
      page: BookedRoute.page,
      path: AppRoutePath.demoBooked.path,
    ),
    TransitionRoute.fadeIn(
      page: StrengthsRoute.page,
      path: AppRoutePath.demoResult.path,
    ),
    // Curriculum browser
    TransitionRoute.fadeIn(
      page: CurriculumRoute.page,
      path: AppRoutePath.curriculum.path,
    ),
    // Cycles & enrollment
    TransitionRoute.fadeIn(
      page: EnrollmentOfferRoute.page,
      path: AppRoutePath.enrollmentOffer.path,
    ),
    TransitionRoute.fadeIn(
      page: CycleDetailRoute.page,
      path: AppRoutePath.cycleDetail.path,
    ),

    // Tutor wizard shell + children
    TransitionRoute.fadeIn(
      page: TutorWizardShellRoute.page,
      path: AppRoutePath.joinTutor.path,
      children: [
        TransitionRoute.fadeIn(
          page: TutorProfileRoute.page,
          path: '',
          initial: true,
        ),
        TransitionRoute.fadeIn(
          page: TutorSubjectsRoute.page,
          path: AppRoutePath.joinTutorSubjects.path,
        ),
        TransitionRoute.fadeIn(
          page: TutorAvailabilityRoute.page,
          path: AppRoutePath.joinTutorAvailability.path,
        ),
        TransitionRoute.fadeIn(
          page: TutorKycRoute.page,
          path: AppRoutePath.joinTutorKyc.path,
        ),
      ],
    ),
    TransitionRoute.fadeIn(
      page: TutorWizardSubmittedRoute.page,
      path: AppRoutePath.joinTutorSubmitted.path,
    ),
    // Agent wizard shell + children
    TransitionRoute.fadeIn(
      page: AgentWizardShellRoute.page,
      path: AppRoutePath.joinAgent.path,
      children: [
        TransitionRoute.fadeIn(
          page: AgentAcademyRoute.page,
          path: '',
          initial: true,
        ),
        TransitionRoute.fadeIn(
          page: AgentContactRoute.page,
          path: AppRoutePath.joinAgentContact.path,
        ),
        TransitionRoute.fadeIn(
          page: AgentSubjectsRoute.page,
          path: AppRoutePath.joinAgentSubjects.path,
        ),
        TransitionRoute.fadeIn(
          page: AgentSeatRoute.page,
          path: AppRoutePath.joinAgentSeat.path,
        ),
      ],
    ),
    TransitionRoute.fadeIn(
      page: AgentWizardSubmittedRoute.page,
      path: AppRoutePath.joinAgentSubmitted.path,
    ),
    // Auth
    TransitionRoute.fadeIn(
      page: LoginRoute.page,
      path: AppRoutePath.login.path,
    ),
    TransitionRoute.fadeIn(
      page: SignUpRoute.page,
      path: AppRoutePath.signUp.path,
    ),
    // Unknown/stale URLs fall back to the home shell.
    RedirectRoute(path: '*', redirectTo: '/'),
  ];

  List<AutoRoute> get sharedSettingsRoutes => [
    TransitionRoute.fadeIn(
      page: SettingsShellRoute.page,
      path: AppRoutePath.settings.path,
      children: [
        TransitionRoute.fadeIn(
          page: ProfileRoute.page,
          path: AppRoutePath.settingsProfile.path,
          initial: true,
        ),
        TransitionRoute.fadeIn(
          page: SettingsRoute.page,
          path: AppRoutePath.settingsSettings.path,
        ),
        TransitionRoute.fadeIn(
          page: NotificationsRoute.page,
          path: AppRoutePath.settingsNotifications.path,
        ),
      ],
    ),
  ];
}
