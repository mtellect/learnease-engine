/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../../features/tutor_management/models/pnd_state.dart' as _i4erza8c;

abstract class TutorEarning
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorEarning._({
    required this.id,
    required this.sessionId,
    required this.subject,
    required this.studentName,
    required this.date,
    required this.amount,
    required this.state,
  });

  factory TutorEarning({
    required String id,
    required String sessionId,
    required String subject,
    required String studentName,
    required DateTime date,
    required double amount,
    required _i4erza8c.PndState state,
  }) = _TutorEarningImpl;

  factory TutorEarning.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorEarning(
      id: jsonSerialization['id'] as String,
      sessionId: jsonSerialization['sessionId'] as String,
      subject: jsonSerialization['subject'] as String,
      studentName: jsonSerialization['studentName'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      amount: (jsonSerialization['amount'] as num).toDouble(),
      state: _i4erza8c.PndState.fromJson(
        (jsonSerialization['state'] as String),
      ),
    );
  }

  String id;

  String sessionId;

  String subject;

  String studentName;

  DateTime date;

  double amount;

  _i4erza8c.PndState state;

  /// Returns a shallow copy of this [TutorEarning]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorEarning copyWith({
    String? id,
    String? sessionId,
    String? subject,
    String? studentName,
    DateTime? date,
    double? amount,
    _i4erza8c.PndState? state,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorEarning',
      'id': id,
      'sessionId': sessionId,
      'subject': subject,
      'studentName': studentName,
      'date': date.toJson(),
      'amount': amount,
      'state': state.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorEarning',
      'id': id,
      'sessionId': sessionId,
      'subject': subject,
      'studentName': studentName,
      'date': date.toJson(),
      'amount': amount,
      'state': state.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorEarningImpl extends TutorEarning {
  _TutorEarningImpl({
    required String id,
    required String sessionId,
    required String subject,
    required String studentName,
    required DateTime date,
    required double amount,
    required _i4erza8c.PndState state,
  }) : super._(
         id: id,
         sessionId: sessionId,
         subject: subject,
         studentName: studentName,
         date: date,
         amount: amount,
         state: state,
       );

  /// Returns a shallow copy of this [TutorEarning]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorEarning copyWith({
    String? id,
    String? sessionId,
    String? subject,
    String? studentName,
    DateTime? date,
    double? amount,
    _i4erza8c.PndState? state,
  }) {
    return TutorEarning(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      subject: subject ?? this.subject,
      studentName: studentName ?? this.studentName,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      state: state ?? this.state,
    );
  }
}
