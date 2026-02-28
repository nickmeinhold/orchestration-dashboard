/// Backend connection configuration.
class AppConfig {
  static const String httpBaseUrl = 'http://localhost:3001';
  static const String wsUrl = 'ws://localhost:3001/ws';
  static const String apiPrefix = '/api';

  static String get apiBaseUrl => '$httpBaseUrl$apiPrefix';
  static String get sessionsUrl => '$apiBaseUrl/sessions';
  static String get agentsUrl => '$apiBaseUrl/agents';
  static String get teamsUrl => '$apiBaseUrl/teams';
  static String get healthUrl => '$apiBaseUrl/health';
}
