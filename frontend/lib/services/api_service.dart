import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';

/// REST client for the backend API.
class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Health check.
  Future<bool> healthCheck() async {
    try {
      final response = await _client.get(Uri.parse(AppConfig.healthUrl));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// List all sessions.
  Future<List<Map<String, dynamic>>> listSessions() async {
    final response = await _client.get(Uri.parse(AppConfig.sessionsUrl));
    if (response.statusCode != 200) throw Exception('Failed to list sessions');
    return (jsonDecode(response.body) as List).cast<Map<String, dynamic>>();
  }

  /// Get session details.
  Future<Map<String, dynamic>> getSession(String sessionId) async {
    final response = await _client.get(
      Uri.parse('${AppConfig.sessionsUrl}/$sessionId'),
    );
    if (response.statusCode != 200) throw Exception('Session not found');
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Launch a session via REST.
  Future<Map<String, dynamic>> launchSession(Map<String, dynamic> config) async {
    final response = await _client.post(
      Uri.parse(AppConfig.sessionsUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(config),
    );
    if (response.statusCode != 201) throw Exception('Failed to launch session');
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Close a session.
  Future<void> closeSession(String sessionId) async {
    await _client.delete(Uri.parse('${AppConfig.sessionsUrl}/$sessionId'));
  }

  /// List agent configs.
  Future<List<Map<String, dynamic>>> listAgentConfigs() async {
    final response = await _client.get(Uri.parse(AppConfig.agentsUrl));
    if (response.statusCode != 200) throw Exception('Failed to list agents');
    return (jsonDecode(response.body) as List).cast<Map<String, dynamic>>();
  }

  /// Save agent config.
  Future<void> saveAgentConfig(String name, Map<String, dynamic> config) async {
    await _client.post(
      Uri.parse(AppConfig.agentsUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, ...config}),
    );
  }

  void dispose() => _client.close();
}
