/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:learnease_server/src/generated/features/demo/models/demo_slot.dart'
    as _isjghmua;
import 'package:learnease_server/src/generated/features/demo/models/demo_subject.dart'
    as _ia4f3gi1;
import 'package:learnease_server/src/generated/features/demo/models/demo_tutor.dart'
    as _ick0dj92;
import 'package:learnease_server/src/generated/features/demo/models/demo_ward.dart'
    as _itifazya;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'features/demo/models/demo_assessment_view.dart' as _i8disqq0;
import 'features/demo/models/demo_booking.dart' as _i170oo69;
import 'features/demo/models/demo_slot.dart' as _izmkndlx;
import 'features/demo/models/demo_subject.dart' as _idgvylmn;
import 'features/demo/models/demo_tutor.dart' as _ibnar2xq;
import 'features/demo/models/demo_tutor_reason.dart' as _iutbwxrp;
import 'features/demo/models/demo_ward.dart' as _i9guv6qf;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'features/demo/models/demo_assessment_view.dart';
export 'features/demo/models/demo_booking.dart';
export 'features/demo/models/demo_slot.dart';
export 'features/demo/models/demo_subject.dart';
export 'features/demo/models/demo_tutor.dart';
export 'features/demo/models/demo_tutor_reason.dart';
export 'features/demo/models/demo_ward.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i8disqq0.DemoAssessmentView) {
      return _i8disqq0.DemoAssessmentView.fromJson(data) as T;
    }
    if (t == _i170oo69.DemoBooking) {
      return _i170oo69.DemoBooking.fromJson(data) as T;
    }
    if (t == _izmkndlx.DemoSlot) {
      return _izmkndlx.DemoSlot.fromJson(data) as T;
    }
    if (t == _idgvylmn.DemoSubject) {
      return _idgvylmn.DemoSubject.fromJson(data) as T;
    }
    if (t == _ibnar2xq.DemoTutor) {
      return _ibnar2xq.DemoTutor.fromJson(data) as T;
    }
    if (t == _iutbwxrp.DemoTutorReason) {
      return _iutbwxrp.DemoTutorReason.fromJson(data) as T;
    }
    if (t == _i9guv6qf.DemoWard) {
      return _i9guv6qf.DemoWard.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_i8disqq0.DemoAssessmentView?>()) {
      return (data != null ? _i8disqq0.DemoAssessmentView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i170oo69.DemoBooking?>()) {
      return (data != null ? _i170oo69.DemoBooking.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izmkndlx.DemoSlot?>()) {
      return (data != null ? _izmkndlx.DemoSlot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idgvylmn.DemoSubject?>()) {
      return (data != null ? _idgvylmn.DemoSubject.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibnar2xq.DemoTutor?>()) {
      return (data != null ? _ibnar2xq.DemoTutor.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iutbwxrp.DemoTutorReason?>()) {
      return (data != null ? _iutbwxrp.DemoTutorReason.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9guv6qf.DemoWard?>()) {
      return (data != null ? _i9guv6qf.DemoWard.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iutbwxrp.DemoTutorReason>) {
      return (data as List)
              .map((e) => deserialize<_iutbwxrp.DemoTutorReason>(e))
              .toList()
          as T;
    }
    if (t == List<_ia4f3gi1.DemoSubject>) {
      return (data as List)
              .map((e) => deserialize<_ia4f3gi1.DemoSubject>(e))
              .toList()
          as T;
    }
    if (t == List<_itifazya.DemoWard>) {
      return (data as List)
              .map((e) => deserialize<_itifazya.DemoWard>(e))
              .toList()
          as T;
    }
    if (t == List<_ick0dj92.DemoTutor>) {
      return (data as List)
              .map((e) => deserialize<_ick0dj92.DemoTutor>(e))
              .toList()
          as T;
    }
    if (t == List<_isjghmua.DemoSlot>) {
      return (data as List)
              .map((e) => deserialize<_isjghmua.DemoSlot>(e))
              .toList()
          as T;
    }
    try {
      return _isp.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i8disqq0.DemoAssessmentView => 'DemoAssessmentView',
      _i170oo69.DemoBooking => 'DemoBooking',
      _izmkndlx.DemoSlot => 'DemoSlot',
      _idgvylmn.DemoSubject => 'DemoSubject',
      _ibnar2xq.DemoTutor => 'DemoTutor',
      _iutbwxrp.DemoTutorReason => 'DemoTutorReason',
      _i9guv6qf.DemoWard => 'DemoWard',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('learnease.', '');
    }

    switch (data) {
      case _i8disqq0.DemoAssessmentView():
        return 'DemoAssessmentView';
      case _i170oo69.DemoBooking():
        return 'DemoBooking';
      case _izmkndlx.DemoSlot():
        return 'DemoSlot';
      case _idgvylmn.DemoSubject():
        return 'DemoSubject';
      case _ibnar2xq.DemoTutor():
        return 'DemoTutor';
      case _iutbwxrp.DemoTutorReason():
        return 'DemoTutorReason';
      case _i9guv6qf.DemoWard():
        return 'DemoWard';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'DemoAssessmentView') {
      return deserialize<_i8disqq0.DemoAssessmentView>(data['data']);
    }
    if (dataClassName == 'DemoBooking') {
      return deserialize<_i170oo69.DemoBooking>(data['data']);
    }
    if (dataClassName == 'DemoSlot') {
      return deserialize<_izmkndlx.DemoSlot>(data['data']);
    }
    if (dataClassName == 'DemoSubject') {
      return deserialize<_idgvylmn.DemoSubject>(data['data']);
    }
    if (dataClassName == 'DemoTutor') {
      return deserialize<_ibnar2xq.DemoTutor>(data['data']);
    }
    if (dataClassName == 'DemoTutorReason') {
      return deserialize<_iutbwxrp.DemoTutorReason>(data['data']);
    }
    if (dataClassName == 'DemoWard') {
      return deserialize<_i9guv6qf.DemoWard>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _isp.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'learnease';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
