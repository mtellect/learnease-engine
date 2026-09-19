class AppSession {
  final String id;
  final String subject;
  final String tutorName;
  final String studentName;
  final DateTime scheduledAt;
  final int durationMinutes;
  final SessionStatus status;
  final String? recordingUrl;

  const AppSession({
    required this.id,
    required this.subject,
    required this.tutorName,
    required this.studentName,
    required this.scheduledAt,
    required this.durationMinutes,
    this.status = SessionStatus.upcoming,
    this.recordingUrl,
  });
}

enum SessionStatus {
  upcoming,
  live,
  completed,
  cancelled,
}
