import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/message_stream_provider.dart';
import '../../models/sdk_message.dart';
import '../common/json_viewer.dart';

/// Real-time scrolling log of SDK messages.
class MessageStreamPanel extends ConsumerStatefulWidget {
  const MessageStreamPanel({super.key});

  @override
  ConsumerState<MessageStreamPanel> createState() => _MessageStreamPanelState();
}

class _MessageStreamPanelState extends ConsumerState<MessageStreamPanel> {
  final _scrollController = ScrollController();
  String _filter = 'all';
  final bool _autoScroll = true;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(messageStreamProvider);
    final filteredMessages = _filterMessages(messages);

    // Auto-scroll to bottom
    if (_autoScroll && filteredMessages.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        }
      });
    }

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF2A2A4A))),
            ),
            child: Row(
              children: [
                const Icon(Icons.terminal, size: 16, color: Color(0xFF6366F1)),
                const SizedBox(width: 8),
                const Text(
                  'MESSAGE STREAM',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
                const Spacer(),
                Text(
                  '${filteredMessages.length} msgs',
                  style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
                ),
                const SizedBox(width: 8),
                // Filter chips
                ..._buildFilterChips(),
              ],
            ),
          ),
          // Message list
          Expanded(
            child: filteredMessages.isEmpty
                ? const Center(
                    child: Text(
                      'Waiting for messages...',
                      style: TextStyle(color: Color(0xFF6B7280)),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    itemCount: filteredMessages.length,
                    padding: const EdgeInsets.all(8),
                    itemBuilder: (context, index) {
                      return _buildMessageTile(filteredMessages[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFilterChips() {
    const filters = ['all', 'assistant', 'result', 'system', 'user'];
    return filters.map((f) {
      final isActive = _filter == f;
      return Padding(
        padding: const EdgeInsets.only(left: 4),
        child: InkWell(
          onTap: () => setState(() => _filter = f),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFF6366F1).withValues(alpha: 0.2)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isActive
                    ? const Color(0xFF6366F1)
                    : const Color(0xFF2A2A4A),
              ),
            ),
            child: Text(
              f[0].toUpperCase() + f.substring(1),
              style: TextStyle(
                fontSize: 10,
                color: isActive ? const Color(0xFF6366F1) : const Color(0xFF6B7280),
              ),
            ),
          ),
        ),
      );
    }).toList();
  }

  List<TimestampedMessage> _filterMessages(List<TimestampedMessage> messages) {
    if (_filter == 'all') return messages;
    return messages.where((m) {
      return switch (m.message) {
        AssistantMessage() => _filter == 'assistant',
        ResultMessage() => _filter == 'result',
        SystemMessage() => _filter == 'system',
        UserMessage() => _filter == 'user',
        UnknownMessage() => _filter == 'all',
      };
    }).toList();
  }

  Widget _buildMessageTile(TimestampedMessage tsMsg) {
    final msg = tsMsg.message;
    final time = DateTime.fromMillisecondsSinceEpoch(tsMsg.timestamp);
    final timeStr =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:${time.second.toString().padLeft(2, '0')}';

    final (label, color) = switch (msg) {
      AssistantMessage() => ('ASST', const Color(0xFF6366F1)),
      ResultMessage() => ('RSLT', const Color(0xFF22C55E)),
      SystemMessage() => ('SYS', const Color(0xFFF59E0B)),
      UserMessage() => ('USER', const Color(0xFF3B82F6)),
      UnknownMessage() => ('???', const Color(0xFF6B7280)),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  label,
                  style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 8),
              Text(timeStr, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 10)),
            ],
          ),
          const SizedBox(height: 4),
          _buildMessageContent(msg),
        ],
      ),
    );
  }

  Widget _buildMessageContent(SdkMessage msg) {
    return switch (msg) {
      AssistantMessage(:final content) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: content.map(_buildContentBlock).toList(),
        ),
      ResultMessage(:final result) => Text(
          result ?? '(no result)',
          style: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 12),
        ),
      SystemMessage(:final subtype) => Text(
          'System: $subtype',
          style: const TextStyle(color: Color(0xFFFBBF24), fontSize: 12),
        ),
      UserMessage(:final content) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: content.map(_buildContentBlock).toList(),
        ),
      UnknownMessage(:final rawType, :final data) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Unknown type: $rawType',
                style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
            if (data != null) JsonViewer(data: data),
          ],
        ),
    };
  }

  Widget _buildContentBlock(ContentBlock block) {
    return switch (block) {
      TextBlock(:final text) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Text(text,
              style: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 12)),
        ),
      ToolUseBlock(:final name, :final input) => Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E3A),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.build, size: 12, color: Color(0xFFC084FC)),
                  const SizedBox(width: 4),
                  Text(name,
                      style: const TextStyle(
                          color: Color(0xFFC084FC), fontSize: 11, fontWeight: FontWeight.w600)),
                ],
              ),
              if (input != null) ...[
                const SizedBox(height: 4),
                JsonViewer(data: input),
              ],
            ],
          ),
        ),
      ToolResultBlock(:final content, :final isError) => Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isError
                ? const Color(0xFF2D1B1B)
                : const Color(0xFF1B2D1B),
            borderRadius: BorderRadius.circular(4),
          ),
          child: content is String
              ? Text(
                  content,
                  style: TextStyle(
                    color: isError ? const Color(0xFFEF4444) : const Color(0xFF22C55E),
                    fontSize: 11,
                  ),
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                )
              : JsonViewer(data: content),
        ),
      ThinkingBlock(:final thinking) => Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E30),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: const Color(0xFF4B5563).withValues(alpha: 0.3)),
          ),
          child: Text(thinking,
              style: const TextStyle(
                  color: Color(0xFF9CA3AF), fontSize: 11, fontStyle: FontStyle.italic)),
        ),
      UnknownBlock(:final blockType) => Text('[$blockType]',
          style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
      _ => const SizedBox.shrink(),
    };
  }
}
