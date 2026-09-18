part of 'app_router.dart';

enum AppRoutePath {
  home('/'),
  demo('/demo'),
  demoTutor('tutor'),
  demoSlot('slot'),
  demoConfirm('confirm'),
  demoBooked('/demo/booked'),
  demoResult('/demo/result'),
  joinTutor('/join/tutor'),
  joinTutorSubjects('subjects'),
  joinTutorAvailability('availability'),
  joinTutorKyc('kyc'),
  joinTutorSubmitted('/join/tutor/submitted'),
  joinAgent('/join/agent'),
  joinAgentContact('contact'),
  joinAgentSubjects('subjects'),
  joinAgentSeat('seat'),
  joinAgentSubmitted('/join/agent/submitted'),
  login('/login'),
  tutorHome('/tutor'),
  agentHome('/agent');

  final String path;
  const AppRoutePath(this.path);
}
