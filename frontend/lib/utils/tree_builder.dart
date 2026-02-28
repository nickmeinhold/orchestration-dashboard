import '../models/agent_node.dart';

/// Builds agent tree structures from flat event data.
class TreeBuilder {
  /// Build an AgentNode tree from a flat map of agent data.
  static AgentNode buildTree(Map<String, dynamic> json) {
    return AgentNode.fromJson(json);
  }

  /// Find an agent node by ID in a tree.
  static AgentNode? findNode(AgentNode root, String id) {
    if (root.id == id) return root;
    for (final child in root.children) {
      final found = findNode(child, id);
      if (found != null) return found;
    }
    return null;
  }

  /// Count total agents in the tree.
  static int countAgents(AgentNode root) {
    return 1 + root.children.fold(0, (sum, child) => sum + countAgents(child));
  }

  /// Get all leaf agent nodes (no children).
  static List<AgentNode> getLeafAgents(AgentNode root) {
    if (root.children.isEmpty) return [root];
    return root.children.expand((child) => getLeafAgents(child)).toList();
  }
}
