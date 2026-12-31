import 'dart:convert';
import 'dart:io';

class ApiClient {
  ApiClient({this.baseUrl = 'http://10.0.2.2:4000'});

  final String baseUrl;
  String? authToken;

  static String sanitize(String input) {
    return input.replaceAll(RegExp(r'[<>]'), '').trim();
  }

  Future<Map<String, dynamic>> request(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
  }) async {
    final client = HttpClient();
    try {
      final uri = Uri.parse('$baseUrl$path');
      final req = await client.openUrl(method, uri);
      req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      if (authToken != null && authToken!.isNotEmpty) {
        req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $authToken');
      }
      if (body != null) {
        req.write(jsonEncode(body));
      }
      final res = await req.close();
      final raw = await res.transform(utf8.decoder).join();
      final data = raw.isNotEmpty
          ? jsonDecode(raw) as Map<String, dynamic>
          : <String, dynamic>{};
      if (res.statusCode >= 400) {
        throw HttpException(data['error'] as String? ?? 'Request failed');
      }
      return data;
    } finally {
      client.close();
    }
  }
}
