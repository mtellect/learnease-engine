part of 'app_router.dart';

enum AppRoutePath {
  // Home shells
  home('/'),
  homeStudent('student'),
  homeStudentToday('today'),
  homeStudentCourses('courses'),
  homeStudentCycle('cycle'),
  homeStudentHomework('homework'),
  homeStudentTakeHome('take-home'),
  homeStudentProgress('progress'),
  homeStudentCurriculum('curriculum'),
  homeTutor('tutor'),
  homeTutorSchedule('schedule'),
  homeTutorClasses('classes'),
  homeTutorEarnings('earnings'),
  homeTutorOffers('offers'),
  homeTutorStudents('students'),
  homeTutorGrading('grading'),
  homeTutorReports('reports'),
  homeTutorCurriculum('curriculum'),
  homeAgent('agent'),
  homeAgentLeads('leads'),
  homeAgentEnrollments('enrollments'),
  homeAgentTutors('tutors'),
  homeAgentPayments('payments'),
  homeAgentLedger('ledger'),
  homeAgentPayouts('payouts'),
  homeAgentReports('reports'),
  homeAgentCurriculum('curriculum'),
  homeAdmin('admin'),
  homeAdminReports('reports'),
  homeAdminDashboard('dashboard'),
  homeAdminStudents('students'),
  homeAdminTutors('tutors'),
  homeAdminEnrollments('enrollments'),
  homeAdminPayments('payments'),
  homeAdminSettings('settings'),
  homeAdminCurriculum('curriculum'),

  // Cycles & enrollment (root — funnel / cross-shell)
  enrollmentOffer('/offer/:offerId'),
  cycleDetail('/cycle/:cycleId'),

  // Live class shell
  classSession('/class/:sessionId'),
  classRoom(''),
  classBoard('board'),
  classChat('chat'),
  classTakeHome('take-home'),

  // Demo wizard
  demo('/demo'),
  demoTutor('tutor'),
  demoSlot('slot'),
  demoConfirm('confirm'),
  demoBooked('/demo/booked'),
  demoResult('/demo/result'),

  // Tutor wizard
  joinTutor('/join/tutor'),
  joinTutorSubjects('subjects'),
  joinTutorAvailability('availability'),
  joinTutorKyc('kyc'),
  joinTutorSubmitted('/join/tutor/submitted'),

  // Agent wizard
  joinAgent('/join/agent'),
  joinAgentContact('contact'),
  joinAgentSubjects('subjects'),
  joinAgentSeat('seat'),
  joinAgentSubmitted('/join/agent/submitted'),

  // Curriculum browser
  curriculum('/curriculum'),

  // Auth
  login('/login'),
  signUp('/sign-up'),

  // Settings shell (nested under role shells)
  settings('settings'),
  settingsProfile('profile'),
  settingsSettings('settings'),
  settingsNotifications('notifications');

  final String path;
  const AppRoutePath(this.path);
}
