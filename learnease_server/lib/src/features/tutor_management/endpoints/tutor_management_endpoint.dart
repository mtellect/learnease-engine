import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/tutor_management/services/i_tutor_management_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Tutor management endpoint (POC ch.5).
//
// Thin delegation layer over [ITutorManagementService] (registered via
// [StartupService]). The service holds the canned POC data; persisted logic
// replaces it WITHOUT changing these signatures.

/// Approval queue, assignment offers, PND earnings and replacement.
class TutorManagementEndpoint extends Endpoint {
  ITutorManagementService get _service =>
      GetIt.instance<ITutorManagementService>();

  /// Agent approval queue: tutor applications, optionally filtered by status.
  Future<List<TutorApplication>> listApplications(
    Session session, {
    String? status,
  }) => _service.listApplications(session, status: status);

  /// Approves an application; demo-eligible only when KYC has passed (5.1).
  Future<TutorApplication> approveApplication(Session session, String id) =>
      _service.approveApplication(session, id);

  /// Rejects an application (5.1).
  Future<TutorApplication> rejectApplication(Session session, String id) =>
      _service.rejectApplication(session, id);

  /// A tutor's pending assignment offers (5.2/5.3).
  Future<List<TutorOffer>> listOffers(Session session, String tutorId) =>
      _service.listOffers(session, tutorId);

  /// Accepts an assignment offer (first-accepted wins) (5.2).
  Future<TutorOffer> acceptOffer(Session session, String offerId) =>
      _service.acceptOffer(session, offerId);

  /// Declines an assignment offer (5.2).
  Future<TutorOffer> declineOffer(Session session, String offerId) =>
      _service.declineOffer(session, offerId);

  /// Tutor earnings: wallet + PND breakdown + per-session accruals (5.4).
  Future<TutorEarningsSummary> getEarnings(Session session, String tutorId) =>
      _service.getEarnings(session, tutorId);

  /// Requests a withdrawal under the hybrid rules (5.4 / 8.3).
  Future<WithdrawalResult> requestWithdrawal(
    Session session,
    String tutorId,
    double amount,
  ) => _service.requestWithdrawal(session, tutorId, amount);

  /// Reassigns a subject line to a replacement tutor, preserving history (5.5).
  Future<SubjectLine> reassignTutor(
    Session session,
    String subjectLineId,
    String tutorId,
    String tutorName,
  ) => _service.reassignTutor(session, subjectLineId, tutorId, tutorName);
}
