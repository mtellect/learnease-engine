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
import 'package:learnease_client/src/protocol/protocol.dart' as _iroxbj0d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../../features/assessment/models/take_home_question.dart'
    as _if2inobq;
import '../../../features/assessment/models/take_home_submission.dart'
    as _iukd4dtl;
import '../../../features/home/models/take_home.dart' as _iv5a2fpd;

abstract class TakeHomeDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TakeHomeDetail._({
    required this.takeHome,
    required this.questions,
    this.submission,
  });

  factory TakeHomeDetail({
    required _iv5a2fpd.TakeHome takeHome,
    required List<_if2inobq.TakeHomeQuestion> questions,
    _iukd4dtl.TakeHomeSubmission? submission,
  }) = _TakeHomeDetailImpl;

  factory TakeHomeDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return TakeHomeDetail(
      takeHome: _iroxbj0d.Protocol().deserialize<_iv5a2fpd.TakeHome>(
        jsonSerialization['takeHome'],
      ),
      questions: _iroxbj0d.Protocol()
          .deserialize<List<_if2inobq.TakeHomeQuestion>>(
            jsonSerialization['questions'],
          ),
      submission: jsonSerialization['submission'] == null
          ? null
          : _iroxbj0d.Protocol().deserialize<_iukd4dtl.TakeHomeSubmission>(
              jsonSerialization['submission'],
            ),
    );
  }

  _iv5a2fpd.TakeHome takeHome;

  List<_if2inobq.TakeHomeQuestion> questions;

  _iukd4dtl.TakeHomeSubmission? submission;

  /// Returns a shallow copy of this [TakeHomeDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TakeHomeDetail copyWith({
    _iv5a2fpd.TakeHome? takeHome,
    List<_if2inobq.TakeHomeQuestion>? questions,
    _iukd4dtl.TakeHomeSubmission? submission,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TakeHomeDetail',
      'takeHome': takeHome.toJson(),
      'questions': questions.toJson(valueToJson: (v) => v.toJson()),
      if (submission != null) 'submission': submission?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TakeHomeDetail',
      'takeHome': takeHome.toJsonForProtocol(),
      'questions': questions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (submission != null) 'submission': submission?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TakeHomeDetailImpl extends TakeHomeDetail {
  _TakeHomeDetailImpl({
    required _iv5a2fpd.TakeHome takeHome,
    required List<_if2inobq.TakeHomeQuestion> questions,
    _iukd4dtl.TakeHomeSubmission? submission,
  }) : super._(
         takeHome: takeHome,
         questions: questions,
         submission: submission,
       );

  /// Returns a shallow copy of this [TakeHomeDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TakeHomeDetail copyWith({
    _iv5a2fpd.TakeHome? takeHome,
    List<_if2inobq.TakeHomeQuestion>? questions,
    Object? submission = _Undefined,
  }) {
    return TakeHomeDetail(
      takeHome: takeHome ?? this.takeHome.copyWith(),
      questions:
          questions ?? this.questions.map((e0) => e0.copyWith()).toList(),
      submission: submission is _iukd4dtl.TakeHomeSubmission?
          ? submission
          : this.submission?.copyWith(),
    );
  }
}
