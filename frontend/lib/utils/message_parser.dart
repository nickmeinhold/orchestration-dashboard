import 'dart:convert';
import '../models/ws_frame.dart';
import '../models/sdk_message.dart';

/// Parses JSON strings into Dart model objects.
class MessageParser {
  /// Parse a raw WebSocket message string into a WsFrame.
  static WsFrame? parseWsFrame(String raw) {
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return WsFrame.fromJson(json);
    } catch (e) {
      return null;
    }
  }

  /// Parse a raw SDK message map into an SdkMessage.
  static SdkMessage parseSdkMessage(Map<String, dynamic> json) {
    return SdkMessage.fromJson(json);
  }

  /// Encode a client frame to JSON string for sending over WebSocket.
  static String encodeClientFrame(Map<String, dynamic> frame) {
    return jsonEncode(frame);
  }
}
