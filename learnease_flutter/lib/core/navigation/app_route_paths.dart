part of 'app_router.dart';

enum AppRoutePath {
  home('/'),
  demo('/demo'),
  demoTutor('/demo/tutor'),
  demoSlot('/demo/slot'),
  demoConfirm('/demo/confirm'),
  demoBooked('/demo/booked'),
  demoResult('/demo/result'),
  joinTutor('/join/tutor'),
  joinAgent('/join/agent');

  final String path;
  const AppRoutePath(this.path);
}
