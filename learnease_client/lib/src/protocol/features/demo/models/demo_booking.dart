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
import '../../../features/demo/models/demo_slot.dart' as _i9hsczk1;
import '../../../features/demo/models/demo_subject.dart' as _i55lv6wz;
import '../../../features/demo/models/demo_tutor.dart' as _idu60otz;
import '../../../features/demo/models/demo_ward.dart' as _i0eleqlm;

/// A confirmed demo booking (canned).
abstract class DemoBooking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoBooking._({
    required this.id,
    required this.ward,
    required this.subject,
    required this.tutor,
    required this.slot,
    required this.owningAgentId,
  });

  factory DemoBooking({
    required String id,
    required _i0eleqlm.DemoWard ward,
    required _i55lv6wz.DemoSubject subject,
    required _idu60otz.DemoTutor tutor,
    required _i9hsczk1.DemoSlot slot,
    required String owningAgentId,
  }) = _DemoBookingImpl;

  factory DemoBooking.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoBooking(
      id: jsonSerialization['id'] as String,
      ward: _iroxbj0d.Protocol().deserialize<_i0eleqlm.DemoWard>(
        jsonSerialization['ward'],
      ),
      subject: _iroxbj0d.Protocol().deserialize<_i55lv6wz.DemoSubject>(
        jsonSerialization['subject'],
      ),
      tutor: _iroxbj0d.Protocol().deserialize<_idu60otz.DemoTutor>(
        jsonSerialization['tutor'],
      ),
      slot: _iroxbj0d.Protocol().deserialize<_i9hsczk1.DemoSlot>(
        jsonSerialization['slot'],
      ),
      owningAgentId: jsonSerialization['owningAgentId'] as String,
    );
  }

  /// Stable booking id (stub).
  String id;

  _i0eleqlm.DemoWard ward;

  _i55lv6wz.DemoSubject subject;

  _idu60otz.DemoTutor tutor;

  _i9hsczk1.DemoSlot slot;

  /// Owning agent tenant (house for organic arrivals, Q30-Q31).
  String owningAgentId;

  /// Returns a shallow copy of this [DemoBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoBooking copyWith({
    String? id,
    _i0eleqlm.DemoWard? ward,
    _i55lv6wz.DemoSubject? subject,
    _idu60otz.DemoTutor? tutor,
    _i9hsczk1.DemoSlot? slot,
    String? owningAgentId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoBooking',
      'id': id,
      'ward': ward.toJson(),
      'subject': subject.toJson(),
      'tutor': tutor.toJson(),
      'slot': slot.toJson(),
      'owningAgentId': owningAgentId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoBooking',
      'id': id,
      'ward': ward.toJsonForProtocol(),
      'subject': subject.toJsonForProtocol(),
      'tutor': tutor.toJsonForProtocol(),
      'slot': slot.toJsonForProtocol(),
      'owningAgentId': owningAgentId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoBookingImpl extends DemoBooking {
  _DemoBookingImpl({
    required String id,
    required _i0eleqlm.DemoWard ward,
    required _i55lv6wz.DemoSubject subject,
    required _idu60otz.DemoTutor tutor,
    required _i9hsczk1.DemoSlot slot,
    required String owningAgentId,
  }) : super._(
         id: id,
         ward: ward,
         subject: subject,
         tutor: tutor,
         slot: slot,
         owningAgentId: owningAgentId,
       );

  /// Returns a shallow copy of this [DemoBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoBooking copyWith({
    String? id,
    _i0eleqlm.DemoWard? ward,
    _i55lv6wz.DemoSubject? subject,
    _idu60otz.DemoTutor? tutor,
    _i9hsczk1.DemoSlot? slot,
    String? owningAgentId,
  }) {
    return DemoBooking(
      id: id ?? this.id,
      ward: ward ?? this.ward.copyWith(),
      subject: subject ?? this.subject.copyWith(),
      tutor: tutor ?? this.tutor.copyWith(),
      slot: slot ?? this.slot.copyWith(),
      owningAgentId: owningAgentId ?? this.owningAgentId,
    );
  }
}
