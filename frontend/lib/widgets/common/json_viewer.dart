import 'package:flutter/material.dart';

/// Expandable JSON tree viewer widget.
class JsonViewer extends StatefulWidget {
  final dynamic data;
  final bool initiallyExpanded;

  const JsonViewer({
    super.key,
    required this.data,
    this.initiallyExpanded = false,
  });

  @override
  State<JsonViewer> createState() => _JsonViewerState();
}

class _JsonViewerState extends State<JsonViewer> {
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.data == null) {
      return const Text('null', style: TextStyle(color: Color(0xFF6B7280)));
    }

    if (widget.data is String) {
      final str = widget.data as String;
      if (str.length > 100 && !_expanded) {
        return GestureDetector(
          onTap: () => setState(() => _expanded = true),
          child: Text(
            '"${str.substring(0, 100)}..."',
            style: const TextStyle(color: Color(0xFF22C55E), fontSize: 12),
          ),
        );
      }
      return Text(
        '"$str"',
        style: const TextStyle(color: Color(0xFF22C55E), fontSize: 12),
      );
    }

    if (widget.data is num || widget.data is bool) {
      return Text(
        widget.data.toString(),
        style: const TextStyle(color: Color(0xFF3B82F6), fontSize: 12),
      );
    }

    if (widget.data is Map || widget.data is List) {
      final preview = _getPreview();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _expanded ? Icons.expand_more : Icons.chevron_right,
                  size: 14,
                  color: const Color(0xFF6B7280),
                ),
                Text(
                  preview,
                  style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
                ),
              ],
            ),
          ),
          if (_expanded)
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: _buildExpanded(),
            ),
        ],
      );
    }

    return Text(
      widget.data.toString(),
      style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
    );
  }

  String _getPreview() {
    if (widget.data is Map) {
      final map = widget.data as Map;
      return '{${map.length} keys}';
    }
    if (widget.data is List) {
      final list = widget.data as List;
      return '[${list.length} items]';
    }
    return widget.data.toString();
  }

  Widget _buildExpanded() {
    if (widget.data is Map) {
      final map = widget.data as Map;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: map.entries.map((e) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${e.key}: ',
                  style: const TextStyle(color: Color(0xFFC084FC), fontSize: 12),
                ),
                Flexible(child: JsonViewer(data: e.value)),
              ],
            ),
          );
        }).toList(),
      );
    }
    if (widget.data is List) {
      final list = widget.data as List;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: list.asMap().entries.map((e) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '[${e.key}] ',
                  style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                ),
                Flexible(child: JsonViewer(data: e.value)),
              ],
            ),
          );
        }).toList(),
      );
    }
    return const SizedBox.shrink();
  }
}
