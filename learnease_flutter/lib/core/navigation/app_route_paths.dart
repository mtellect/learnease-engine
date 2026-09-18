part of 'app_router.dart';

enum AppRoutePath {
  home('/'),
  demo('/demo'),
  // Shell children use paths relative to /demo.
  demoTutor('tutor'),
  demoSlot('slot'),
  demoConfirm('confirm'),
  demoBooked('/demo/booked'),
  demoResult('/demo/result'),
  joinTutor('/join/tutor'),
  joinAgent('/join/agent');

  final String path;
  const AppRoutePath(this.path);
}
