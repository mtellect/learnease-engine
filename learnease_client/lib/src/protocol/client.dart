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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:learnease_client/src/protocol/features/demo/models/demo_assessment_view.dart'
    as _iqkozsng;
import 'package:learnease_client/src/protocol/features/demo/models/demo_booking.dart'
    as _inlm426p;
import 'package:learnease_client/src/protocol/features/demo/models/demo_slot.dart'
    as _ib9svmfa;
import 'package:learnease_client/src/protocol/features/demo/models/demo_subject.dart'
    as _i9yogtzv;
import 'package:learnease_client/src/protocol/features/demo/models/demo_tutor.dart'
    as _i5xkac21;
import 'package:learnease_client/src/protocol/features/demo/models/demo_ward.dart'
    as _ijkjl1qx;
import 'package:learnease_client/src/protocol/greetings/greeting.dart'
    as _ieutb3y9;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Step-1 demo funnel (free per-subject demos, tutor matching, booking).
/// {@category Endpoint}
class EndpointDemo extends _isc.EndpointRef {
  EndpointDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'demo';

  /// Subjects offered for free demos (catalog stub).
  _ida.Future<List<_i9yogtzv.DemoSubject>> listSubjects() =>
      caller.callServerEndpoint<List<_i9yogtzv.DemoSubject>>(
        'demo',
        'listSubjects',
        {},
      );

  /// The signed-in parent's children (stub identity: Adaeze + 2 wards).
  _ida.Future<List<_ijkjl1qx.DemoWard>> myWards() =>
      caller.callServerEndpoint<List<_ijkjl1qx.DemoWard>>(
        'demo',
        'myWards',
        {},
      );

  /// Ranked tutor candidates for [subjectCode] (transparent boring ranking).
  _ida.Future<List<_i5xkac21.DemoTutor>> rankTutors(String subjectCode) =>
      caller.callServerEndpoint<List<_i5xkac21.DemoTutor>>(
        'demo',
        'rankTutors',
        {'subjectCode': subjectCode},
      );

  /// Bookable slots for [tutorId] (tutor weekly availability stub).
  _ida.Future<List<_ib9svmfa.DemoSlot>> tutorSlots(String tutorId) =>
      caller.callServerEndpoint<List<_ib9svmfa.DemoSlot>>(
        'demo',
        'tutorSlots',
        {'tutorId': tutorId},
      );

  /// Confirms a demo booking (canned: always succeeds, owned by house agent).
  _ida.Future<_inlm426p.DemoBooking> requestDemo(
    String wardId,
    String subjectCode,
    String tutorId,
    String slotId,
  ) => caller.callServerEndpoint<_inlm426p.DemoBooking>(
    'demo',
    'requestDemo',
    {
      'wardId': wardId,
      'subjectCode': subjectCode,
      'tutorId': tutorId,
      'slotId': slotId,
    },
  );

  /// Parent-visible post-demo outcome (strengths only, Q9).
  _ida.Future<_iqkozsng.DemoAssessmentView> demoResult(String bookingId) =>
      caller.callServerEndpoint<_iqkozsng.DemoAssessmentView>(
        'demo',
        'demoResult',
        {'bookingId': bookingId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ieutb3y9.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ieutb3y9.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    demo = EndpointDemo(this);
    greeting = EndpointGreeting(this);
  }

  late final EndpointDemo demo;

  late final EndpointGreeting greeting;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'demo': demo,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
