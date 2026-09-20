import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Tutor management service contract (POC ch.5).
///
/// Covers recruitment/approval (5.1), the assignment offer queue (5.2),
/// multi-agent service (5.3), compensation & PND (5.4) and replacement (5.5).
abstract class ITutorManagementService {
  /// Agent approval queue: tutor applications, optionally filtered by status.
  Future<List<TutorApplication>> listApplications(
    Session session, {
    String? status,
  });

  /// Approves an application; demo-eligible only when KYC has passed (5.1).
  Future<TutorApplication> approveApplication(Session session, String id);

  /// Rejects an application (5.1).
  Future<TutorApplication> rejectApplication(Session session, String id);

  /// A tutor's pending assignment offers (5.2/5.3).
  Future<List<TutorOffer>> listOffers(Session session, String tutorId);

  /// Accepts an assignment offer (first-accepted wins) (5.2).
  Future<TutorOffer> acceptOffer(Session session, String offerId);

  /// Declines an assignment offer (5.2).
  Future<TutorOffer> declineOffer(Session session, String offerId);

  /// Tutor earnings: wallet + PND breakdown + per-session accruals (5.4).
  Future<TutorEarningsSummary> getEarnings(Session session, String tutorId);

  /// Requests a withdrawal under the hybrid rules (5.4 / 8.3).
  Future<WithdrawalResult> requestWithdrawal(
    Session session,
    String tutorId,
    double amount,
  );

  /// Reassigns a subject line to a replacement tutor, preserving history (5.5).
  Future<SubjectLine> reassignTutor(
    Session session,
    String subjectLineId,
    String tutorId,
    String tutorName,
  );
}
