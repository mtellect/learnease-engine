class TakeHome {
  final String id;
  final String sessionId;
  final String subject;
  final String title;
  final String description;
  final DateTime dueDate;
  final TakeHomeType type;
  final TakeHomeStatus status;
  final String? feedback;
  final int? grade;

  const TakeHome({
    required this.id,
    required this.sessionId,
    required this.subject,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.type,
    this.status = TakeHomeStatus.pending,
    this.feedback,
    this.grade,
  });
}

enum TakeHomeType { objective, theory }

enum TakeHomeStatus { pending, submitted, graded, late }
