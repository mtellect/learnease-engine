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

/// A bookable demo time slot.
abstract class DemoSlot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoSlot._({
    required this.id,
    required this.tutorId,
    required this.start,
    required this.end,
    required this.label,
  });

  factory DemoSlot({
    required String id,
    required String tutorId,
    required DateTime start,
    required DateTime end,
    required String label,
  }) = _DemoSlotImpl;

  factory DemoSlot.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoSlot(
      id: jsonSerialization['id'] as String,
      tutorId: jsonSerialization['tutorId'] as String,
      start: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['start']),
      end: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['end']),
      label: jsonSerialization['label'] as String,
    );
  }

  /// Stable slot id (stub).
  String id;

  /// Tutor holding this slot.
  String tutorId;

  /// Slot start in UTC.
  DateTime start;

  /// Slot end in UTC (30 min later, Q6).
  DateTime end;

  /// Human label, e.g. "Tue 4:00 PM".
  String label;

  /// Returns a shallow copy of this [DemoSlot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoSlot copyWith({
    String? id,
    String? tutorId,
    DateTime? start,
    DateTime? end,
    String? label,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoSlot',
      'id': id,
      'tutorId': tutorId,
      'start': start.toJson(),
      'end': end.toJson(),
      'label': label,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoSlot',
      'id': id,
      'tutorId': tutorId,
      'start': start.toJson(),
      'end': end.toJson(),
      'label': label,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoSlotImpl extends DemoSlot {
  _DemoSlotImpl({
    required String id,
    required String tutorId,
    required DateTime start,
    required DateTime end,
    required String label,
  }) : super._(
         id: id,
         tutorId: tutorId,
         start: start,
         end: end,
         label: label,
       );

  /// Returns a shallow copy of this [DemoSlot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoSlot copyWith({
    String? id,
    String? tutorId,
    DateTime? start,
    DateTime? end,
    String? label,
  }) {
    return DemoSlot(
      id: id ?? this.id,
      tutorId: tutorId ?? this.tutorId,
      start: start ?? this.start,
      end: end ?? this.end,
      label: label ?? this.label,
    );
  }
}
