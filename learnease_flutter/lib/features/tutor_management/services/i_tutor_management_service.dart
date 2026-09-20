import 'package:learnease_client/learnease_client.dart';

/// Tutor management backend contract (POC ch.5).
abstract class ITutorManagementService {
  Future<List<TutorApplication>> listApplications({String? status});

  Future<TutorApplication> approveApplication(String id);

  Future<TutorApplication> rejectApplication(String id);

  Future<List<TutorOffer>> listOffers(String tutorId);

  Future<TutorOffer> acceptOffer(String offerId);

  Future<TutorOffer> declineOffer(String offerId);

  Future<TutorEarningsSummary> getEarnings(String tutorId);

  Future<WithdrawalResult> requestWithdrawal(String tutorId, double amount);

  Future<SubjectLine> reassignTutor(
    String subjectLineId,
    String tutorId,
    String tutorName,
  );
}
