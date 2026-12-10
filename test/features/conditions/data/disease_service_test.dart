import 'package:flutter_test/flutter_test.dart';
import 'package:heloderma/core/services/disease_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('requests disease suggestions from the configured backend', () async {
    late Uri requestedUri;
    final client = MockClient((request) async {
      requestedUri = request.url;
      return http.Response('["Asthma", "Allergies"]', 200);
    });
    addTearDown(client.close);
    final service = DiseaseService(client: client);

    final suggestions = await service.search(' asthma ', limit: 3);

    expect(requestedUri.origin, 'https://77.216.224.127:5000');
    expect(requestedUri.path, '/disease-suggestions/get');
    expect(requestedUri.queryParameters, {
      'prefix': 'asthma',
      'k': '3',
      'language': 'any',
    });
    expect(suggestions, ['Asthma', 'Allergies']);
  });
}
