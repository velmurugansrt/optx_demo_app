import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:optx_datadog_demo/core/config/app_config.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_services.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() =>
      statusCode == null ? message : 'HTTP $statusCode: $message';
}

/// Thin HTTP wrapper. Requests are auto-tracked as Datadog RUM resources
/// because [AppLogger.httpLog] enables HTTP tracking on the SDK config.
class ApiClient {
  ApiClient({http.Client? client, this.baseUrl = AppConfig.apiBaseUrl})
    : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl;
  static const Duration _timeout = Duration(seconds: 20);

  Future<dynamic> get(String path, {Map<String, String>? query}) =>
      _send('GET', path, query: query);

  Future<dynamic> post(String path, Map<String, Object?> body) =>
      _send('POST', path, body: body);

  Future<dynamic> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, Object?>? body,
  }) async {
    final Uri uri = Uri.parse('$baseUrl$path').replace(queryParameters: query);
    try {
      final http.Response response = method == 'POST'
          ? await _client
                .post(
                  uri,
                  headers: <String, String>{
                    'Content-Type': 'application/json; charset=UTF-8',
                  },
                  body: jsonEncode(body),
                )
                .timeout(_timeout)
          : await _client.get(uri).timeout(_timeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException(
          response.reasonPhrase ?? 'Request failed',
          statusCode: response.statusCode,
        );
      }
      return jsonDecode(response.body);
    } catch (e) {
      await AnalyticsService().sendCustomAction(
        AnalyticsEvents.API_REQUEST_FAILURE,
        parameters: <String, Object?>{
          'method': method,
          'path': path,
          'error': e.toString(),
        },
      );
      if (e is ApiException) rethrow;
      throw ApiException(e.toString());
    }
  }
}
