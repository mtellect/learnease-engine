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
import '../../../features/curriculum/models/topic.dart' as _igszqic1;
import '../../../features/curriculum/models/topic_node.dart' as _i29l07l0;

abstract class TopicNode
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TopicNode._({
    required this.topic,
    required this.children,
  });

  factory TopicNode({
    required _igszqic1.Topic topic,
    required List<_i29l07l0.TopicNode> children,
  }) = _TopicNodeImpl;

  factory TopicNode.fromJson(Map<String, dynamic> jsonSerialization) {
    return TopicNode(
      topic: _iroxbj0d.Protocol().deserialize<_igszqic1.Topic>(
        jsonSerialization['topic'],
      ),
      children: _iroxbj0d.Protocol().deserialize<List<_i29l07l0.TopicNode>>(
        jsonSerialization['children'],
      ),
    );
  }

  _igszqic1.Topic topic;

  List<_i29l07l0.TopicNode> children;

  /// Returns a shallow copy of this [TopicNode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TopicNode copyWith({
    _igszqic1.Topic? topic,
    List<_i29l07l0.TopicNode>? children,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TopicNode',
      'topic': topic.toJson(),
      'children': children.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TopicNode',
      'topic': topic.toJsonForProtocol(),
      'children': children.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TopicNodeImpl extends TopicNode {
  _TopicNodeImpl({
    required _igszqic1.Topic topic,
    required List<_i29l07l0.TopicNode> children,
  }) : super._(
         topic: topic,
         children: children,
       );

  /// Returns a shallow copy of this [TopicNode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TopicNode copyWith({
    _igszqic1.Topic? topic,
    List<_i29l07l0.TopicNode>? children,
  }) {
    return TopicNode(
      topic: topic ?? this.topic.copyWith(),
      children: children ?? this.children.map((e0) => e0.copyWith()).toList(),
    );
  }
}
