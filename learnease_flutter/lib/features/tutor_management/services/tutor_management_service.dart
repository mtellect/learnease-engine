import 'package:learnease_client/learnease_client.dart';

import 'i_tutor_management_service.dart';

export 'i_tutor_management_service.dart';

/// Thin wrapper over the generated tutorManagement endpoint.
class TutorManagementService implements ITutorManagementService {
  final EndpointTutorManagement _tutorManagement;

  TutorManagementService({required this._tutorManagement});

  @override
  Future<List<TutorApplication>> listApplications({String? status}) =>
      _tutorManagement.listApplications(status: status);

  @override
  Future<TutorApplication> approveApplication(String id) =>
      _tutorManagement.approveApplication(id);

  @override
  Future<TutorApplication> rejectApplication(String id) =>
      _tutorManagement.rejectApplication(id);

  @override
  Future<List<TutorOffer>> listOffers(String tutorId) =>
      _tutorManagement.listOffers(tutorId);

  @override
  Future<TutorOffer> acceptOffer(String offerId) =>
      _tutorManagement.acceptOffer(offerId);

  @override
  Future<TutorOffer> declineOffer(String offerId) =>
      _tutorManagement.declineOffer(offerId);

  @override
  Future<TutorEarningsSummary> getEarnings(String tutorId) =>
      _tutorManagement.getEarnings(tutorId);

  @override
  Future<WithdrawalResult> requestWithdrawal(String tutorId, double amount) =>
      _tutorManagement.requestWithdrawal(tutorId, amount);

  @override
  Future<SubjectLine> reassignTutor(
    String subjectLineId,
    String tutorId,
    String tutorName,
  ) => _tutorManagement.reassignTutor(subjectLineId, tutorId, tutorName);
}
