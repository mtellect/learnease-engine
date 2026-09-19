import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Homepage placeholder endpoint (POC).
//
// PLACEHOLDER: every method returns canned stub data mirroring the app's
// former MockData so the student/tutor home tabs are clickable end-to-end
// with zero backend. Persisted logic replaces these bodies WITHOUT changing
// the signatures.

/// Homepage data: sessions, take-homes and wallets per role.
class HomeEndpoint extends Endpoint {
  Future<List<ClassSession>> studentSessions(Session session) async {
    final now = DateTime.now();
    return [
      ClassSession(
        id: 'sess-001',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Adaeze',
        scheduledAt: now.add(const Duration(hours: 2)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-002',
        subject: 'English',
        tutorName: 'David',
        studentName: 'Adaeze',
        scheduledAt: now.add(const Duration(days: 1, hours: 3)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-003',
        subject: 'Science',
        tutorName: 'Jane',
        studentName: 'Adaeze',
        scheduledAt: now.subtract(const Duration(days: 2)),
        durationMinutes: 30,
        status: SessionStatus.completed,
        recordingUrl: 'https://example.com/recording/sess-003',
      ),
      ClassSession(
        id: 'sess-004',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Adaeze',
        scheduledAt: now.subtract(const Duration(minutes: 5)),
        durationMinutes: 30,
        status: SessionStatus.live,
      ),
      ClassSession(
        id: 'sess-005',
        subject: 'English',
        tutorName: 'David',
        studentName: 'Adaeze',
        scheduledAt: now.add(const Duration(hours: 4)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
    ];
  }

  Future<List<ClassSession>> tutorSessions(Session session) async {
    final now = DateTime.now();
    return [
      ClassSession(
        id: 'sess-010',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Chidi',
        scheduledAt: now.add(const Duration(hours: 1)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-011',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Amara',
        scheduledAt: now.add(const Duration(hours: 4)),
        durationMinutes: 30,
        status: SessionStatus.upcoming,
      ),
      ClassSession(
        id: 'sess-012',
        subject: 'Science',
        tutorName: 'Jane',
        studentName: 'Emeka',
        scheduledAt: now.subtract(const Duration(days: 1)),
        durationMinutes: 30,
        status: SessionStatus.completed,
      ),
      ClassSession(
        id: 'sess-013',
        subject: 'Mathematics',
        tutorName: 'Jane',
        studentName: 'Chidi',
        scheduledAt: now.subtract(const Duration(minutes: 5)),
        durationMinutes: 30,
        status: SessionStatus.live,
      ),
    ];
  }

  Future<List<TakeHome>> studentTakeHomes(Session session) async {
    final now = DateTime.now();
    return [
      TakeHome(
        id: 'th-001',
        sessionId: 'sess-003',
        subject: 'Science',
        title: 'Photosynthesis Worksheet',
        description: 'Complete questions 1-10 on the worksheet',
        dueDate: now.add(const Duration(days: 3)),
        type: TakeHomeType.objective,
        status: TakeHomeStatus.pending,
      ),
      TakeHome(
        id: 'th-002',
        sessionId: 'sess-001',
        subject: 'Mathematics',
        title: 'Fractions Practice',
        description: 'Solve the fraction problems on page 5',
        dueDate: now.add(const Duration(days: 5)),
        type: TakeHomeType.theory,
        status: TakeHomeStatus.submitted,
      ),
      TakeHome(
        id: 'th-003',
        sessionId: 'sess-003',
        subject: 'Science',
        title: 'Ecosystem Quiz',
        description: 'Multiple-choice quiz on ecosystems',
        dueDate: now.subtract(const Duration(days: 1)),
        type: TakeHomeType.objective,
        status: TakeHomeStatus.graded,
        feedback: 'Great work — review question 4 on food webs.',
        grade: 85,
      ),
      TakeHome(
        id: 'th-004',
        sessionId: 'sess-002',
        subject: 'English',
        title: 'Essay Draft',
        description: 'First draft of the persuasive essay',
        dueDate: now.subtract(const Duration(days: 1)),
        type: TakeHomeType.theory,
        status: TakeHomeStatus.late,
      ),
    ];
  }

  Future<List<TakeHome>> tutorTakeHomes(Session session) async {
    final now = DateTime.now();
    return [
      TakeHome(
        id: 'th-010',
        sessionId: 'sess-012',
        subject: 'Science',
        title: 'Ecosystem Quiz',
        description: "Grade Chidi's ecosystem quiz submission",
        dueDate: now.subtract(const Duration(hours: 6)),
        type: TakeHomeType.objective,
        status: TakeHomeStatus.submitted,
      ),
      TakeHome(
        id: 'th-011',
        sessionId: 'sess-011',
        subject: 'Mathematics',
        title: 'Algebra Homework',
        description: "Grade Amara's algebra homework",
        dueDate: now.add(const Duration(days: 1)),
        type: TakeHomeType.theory,
        status: TakeHomeStatus.pending,
      ),
    ];
  }

  Future<Wallet> studentWallet(Session session) async {
    final now = DateTime.now();
    return Wallet(
      balance: 25000.0,
      recentTransactions: [
        WalletTransaction(
          id: 'txn-001',
          description: 'Wallet top-up',
          amount: 50000.0,
          type: TransactionType.credit,
          date: now.subtract(const Duration(days: 7)),
        ),
        WalletTransaction(
          id: 'txn-002',
          description: 'Mathematics cycle (4 sessions)',
          amount: -12000.0,
          type: TransactionType.debit,
          date: now.subtract(const Duration(days: 5)),
        ),
        WalletTransaction(
          id: 'txn-003',
          description: 'English cycle (4 sessions)',
          amount: -12000.0,
          type: TransactionType.debit,
          date: now.subtract(const Duration(days: 3)),
        ),
      ],
    );
  }

  Future<Wallet> tutorWallet(Session session) async {
    final now = DateTime.now();
    return Wallet(
      balance: 45000.0,
      recentTransactions: [
        WalletTransaction(
          id: 'txn-010',
          description: 'Session with Chidi (Maths)',
          amount: 3000.0,
          type: TransactionType.credit,
          date: now.subtract(const Duration(days: 1)),
        ),
        WalletTransaction(
          id: 'txn-011',
          description: 'Session with Amara (Maths)',
          amount: 3000.0,
          type: TransactionType.credit,
          date: now.subtract(const Duration(days: 2)),
        ),
        WalletTransaction(
          id: 'txn-012',
          description: 'Withdrawal to bank',
          amount: -20000.0,
          type: TransactionType.debit,
          date: now.subtract(const Duration(days: 3)),
        ),
      ],
    );
  }
}
