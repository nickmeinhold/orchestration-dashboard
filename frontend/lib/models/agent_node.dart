import 'package:freezed_annotation/freezed_annotation.dart';

part 'agent_node.freezed.dart';
part 'agent_node.g.dart';

@freezed
class AgentNode with _$AgentNode {
  const factory AgentNode({
    required String id,
    required String name,
    String? parentId,
    required String status,
    String? model,
    String? activeTool,
    required int startedAt,
    int? endedAt,
    @Default([]) List<AgentNode> children,
  }) = _AgentNode;

  factory AgentNode.fromJson(Map<String, dynamic> json) =>
      _$AgentNodeFromJson(json);
}
