import 'dart:convert';

import 'package:http/http.dart' as http;

class DiseaseService {
  DiseaseService({http.Client? client, String? baseUrl})
    : _client = client ?? http.Client(),
      _ownsClient = client == null,
      _baseUrl = Uri.parse(baseUrl ?? _defaultBaseUrl);

  static const _defaultBaseUrl = String.fromEnvironment(
    'HELODERMA_BACKEND_URL',
    defaultValue: 'https://77.216.224.127:5000',
  );

  final http.Client _client;
  final bool _ownsClient;
  final Uri _baseUrl;

  Future<List<String>> search(String query, {int limit = 5, String language='any'}) async {
    final prefix = query.trim();
    if (prefix.isEmpty) return const [];

    final uri = _baseUrl
        .resolve('/disease-suggestions/get')
        .replace(
          queryParameters: {'prefix': prefix, 'k': '$limit', 'language': language},
        );
    final response = await _client.get(uri).timeout(const Duration(seconds: 8));

    if (response.statusCode != 200) {
      throw Exception('Disease suggestions failed (${response.statusCode}).');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List || decoded.any((item) => item is! String)) {
      throw const FormatException('Invalid disease suggestions response.');
    }
    return decoded.cast<String>();
  }

  void close() {
    if (_ownsClient) _client.close();
  }
}
