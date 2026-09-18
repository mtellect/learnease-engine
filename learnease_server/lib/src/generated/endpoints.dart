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
import 'package:serverpod/serverpod.dart' as _is;
import '../features/demo/endpoints/demo_endpoint.dart' as _i4m24q7n;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'demo': _i4m24q7n.DemoEndpoint()
        ..initialize(
          server,
          'demo',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['demo'] = _is.EndpointConnector(
      name: 'demo',
      endpoint: endpoints['demo']!,
      methodConnectors: {
        'listSubjects': _is.MethodConnector(
          name: 'listSubjects',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _i4m24q7n.DemoEndpoint)
                  .listSubjects(session),
        ),
        'myWards': _is.MethodConnector(
          name: 'myWards',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _i4m24q7n.DemoEndpoint).myWards(
                session,
              ),
        ),
        'rankTutors': _is.MethodConnector(
          name: 'rankTutors',
          params: {
            'subjectCode': _is.ParameterDescription(
              name: 'subjectCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).rankTutors(
                    session,
                    params['subjectCode'],
                  ),
        ),
        'tutorSlots': _is.MethodConnector(
          name: 'tutorSlots',
          params: {
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).tutorSlots(
                    session,
                    params['tutorId'],
                  ),
        ),
        'requestDemo': _is.MethodConnector(
          name: 'requestDemo',
          params: {
            'wardId': _is.ParameterDescription(
              name: 'wardId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectCode': _is.ParameterDescription(
              name: 'subjectCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'slotId': _is.ParameterDescription(
              name: 'slotId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).requestDemo(
                    session,
                    params['wardId'],
                    params['subjectCode'],
                    params['tutorId'],
                    params['slotId'],
                  ),
        ),
        'demoResult': _is.MethodConnector(
          name: 'demoResult',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).demoResult(
                    session,
                    params['bookingId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
