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
import '../../../features/demo/models/demo_booking.dart' as _istt3gvg;

/// Parent-visible post-demo outcome (strengths only, Q9).
abstract class DemoAssessmentView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoAssessmentView._({
    required this.booking,
    required this.strengths,
    required this.headline,
  });

  factory DemoAssessmentView({
    required _istt3gvg.DemoBooking booking,
    required List<String> strengths,
    required String headline,
  }) = _DemoAssessmentViewImpl;

  factory DemoAssessmentView.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoAssessmentView(
      booking: _iroxbj0d.Protocol().deserialize<_istt3gvg.DemoBooking>(
        jsonSerialization['booking'],
      ),
      strengths: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['strengths'],
      ),
      headline: jsonSerialization['headline'] as String,
    );
  }

  _istt3gvg.DemoBooking booking;

  /// Sanitized strengths shared with the parent (full notes stay agent-only).
  List<String> strengths;

  /// Tutor's headline for the parent, e.g. "Ready for Fractions 2".
  String headline;

  /// Returns a shallow copy of this [DemoAssessmentView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoAssessmentView copyWith({
    _istt3gvg.DemoBooking? booking,
    List<String>? strengths,
    String? headline,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoAssessmentView',
      'booking': booking.toJson(),
      'strengths': strengths.toJson(),
      'headline': headline,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoAssessmentView',
      'booking': booking.toJsonForProtocol(),
      'strengths': strengths.toJson(),
      'headline': headline,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoAssessmentViewImpl extends DemoAssessmentView {
  _DemoAssessmentViewImpl({
    required _istt3gvg.DemoBooking booking,
    required List<String> strengths,
    required String headline,
  }) : super._(
         booking: booking,
         strengths: strengths,
         headline: headline,
       );

  /// Returns a shallow copy of this [DemoAssessmentView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoAssessmentView copyWith({
    _istt3gvg.DemoBooking? booking,
    List<String>? strengths,
    String? headline,
  }) {
    return DemoAssessmentView(
      booking: booking ?? this.booking.copyWith(),
      strengths: strengths ?? this.strengths.map((e0) => e0).toList(),
      headline: headline ?? this.headline,
    );
  }
}
