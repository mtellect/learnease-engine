import '../models/app_session.dart';
import '../models/take_home.dart';
import '../models/wallet.dart';

class MockData {
  MockData._();

  static final studentSessions = [
    AppSession(
      id: 'sess-001',
      subject: 'Mathematics',
      tutorName: 'Jane',
      studentName: 'Adaeze',
      scheduledAt: DateTime.now().add(const Duration(hours: 2)),
      durationMinutes: 30,
      status: SessionStatus.upcoming,
    ),
    AppSession(
      id: 'sess-002',
      subject: 'English',
      tutorName: 'David',
      studentName: 'Adaeze',
      scheduledAt: DateTime.now().add(const Duration(days: 1, hours: 3)),
      durationMinutes: 30,
      status: SessionStatus.upcoming,
    ),
    AppSession(
      id: 'sess-003',
      subject: 'Science',
      tutorName: 'Jane',
      studentName: 'Adaeze',
      scheduledAt: DateTime.now().subtract(const Duration(days: 2)),
      durationMinutes: 30,
      status: SessionStatus.completed,
      recordingUrl: 'https://example.com/recording/sess-003',
    ),
    AppSession(
      id: 'sess-004',
      subject: 'Mathematics',
      tutorName: 'Jane',
      studentName: 'Adaeze',
      scheduledAt: DateTime.now().subtract(const Duration(minutes: 5)),
      durationMinutes: 30,
      status: SessionStatus.live,
    ),
    AppSession(
      id: 'sess-005',
      subject: 'English',
      tutorName: 'David',
      studentName: 'Adaeze',
      scheduledAt: DateTime.now().add(const Duration(hours: 4)),
      durationMinutes: 30,
      status: SessionStatus.upcoming,
    ),
  ];

  static final tutorSessions = [
    AppSession(
      id: 'sess-010',
      subject: 'Mathematics',
      tutorName: 'Jane',
      studentName: 'Chidi',
      scheduledAt: DateTime.now().add(const Duration(hours: 1)),
      durationMinutes: 30,
      status: SessionStatus.upcoming,
    ),
    AppSession(
      id: 'sess-011',
      subject: 'Mathematics',
      tutorName: 'Jane',
      studentName: 'Amara',
      scheduledAt: DateTime.now().add(const Duration(hours: 4)),
      durationMinutes: 30,
      status: SessionStatus.upcoming,
    ),
    AppSession(
      id: 'sess-012',
      subject: 'Science',
      tutorName: 'Jane',
      studentName: 'Emeka',
      scheduledAt: DateTime.now().subtract(const Duration(days: 1)),
      durationMinutes: 30,
      status: SessionStatus.completed,
    ),
    AppSession(
      id: 'sess-013',
      subject: 'Mathematics',
      tutorName: 'Jane',
      studentName: 'Chidi',
      scheduledAt: DateTime.now().subtract(const Duration(minutes: 5)),
      durationMinutes: 30,
      status: SessionStatus.live,
    ),
  ];

  static final studentTakeHomes = [
    TakeHome(
      id: 'th-001',
      sessionId: 'sess-003',
      subject: 'Science',
      title: 'Photosynthesis Worksheet',
      description: 'Complete questions 1-10 on the worksheet',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      type: TakeHomeType.objective,
      status: TakeHomeStatus.pending,
    ),
    TakeHome(
      id: 'th-002',
      sessionId: 'sess-001',
      subject: 'Mathematics',
      title: 'Fractions Practice',
      description: 'Solve the fraction problems on page 5',
      dueDate: DateTime.now().add(const Duration(days: 5)),
      type: TakeHomeType.theory,
      status: TakeHomeStatus.submitted,
    ),
    TakeHome(
      id: 'th-003',
      sessionId: 'sess-003',
      subject: 'Science',
      title: 'Ecosystem Quiz',
      description: 'Multiple-choice quiz on ecosystems',
      dueDate: DateTime.now().subtract(const Duration(days: 1)),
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
      dueDate: DateTime.now().subtract(const Duration(days: 1)),
      type: TakeHomeType.theory,
      status: TakeHomeStatus.late,
    ),
  ];

  static final tutorTakeHomes = [
    TakeHome(
      id: 'th-010',
      sessionId: 'sess-012',
      subject: 'Science',
      title: 'Ecosystem Quiz',
      description: 'Grade Chidi\'s ecosystem quiz submission',
      dueDate: DateTime.now().subtract(const Duration(hours: 6)),
      type: TakeHomeType.objective,
      status: TakeHomeStatus.submitted,
    ),
    TakeHome(
      id: 'th-011',
      sessionId: 'sess-011',
      subject: 'Mathematics',
      title: 'Algebra Homework',
      description: 'Grade Amara\'s algebra homework',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      type: TakeHomeType.theory,
      status: TakeHomeStatus.pending,
    ),
  ];

  static final studentWallet = Wallet(
    balance: 25000.0,
    recentTransactions: [
      WalletTransaction(
        id: 'txn-001',
        description: 'Wallet top-up',
        amount: 50000.0,
        type: TransactionType.credit,
        date: DateTime.now().subtract(const Duration(days: 7)),
      ),
      WalletTransaction(
        id: 'txn-002',
        description: 'Mathematics cycle (4 sessions)',
        amount: -12000.0,
        type: TransactionType.debit,
        date: DateTime.now().subtract(const Duration(days: 5)),
      ),
      WalletTransaction(
        id: 'txn-003',
        description: 'English cycle (4 sessions)',
        amount: -12000.0,
        type: TransactionType.debit,
        date: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ],
  );

  static final tutorWallet = Wallet(
    balance: 45000.0,
    recentTransactions: [
      WalletTransaction(
        id: 'txn-010',
        description: 'Session with Chidi (Maths)',
        amount: 3000.0,
        type: TransactionType.credit,
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      WalletTransaction(
        id: 'txn-011',
        description: 'Session with Amara (Maths)',
        amount: 3000.0,
        type: TransactionType.credit,
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
      WalletTransaction(
        id: 'txn-012',
        description: 'Withdrawal to bank',
        amount: -20000.0,
        type: TransactionType.debit,
        date: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ],
  );
}
