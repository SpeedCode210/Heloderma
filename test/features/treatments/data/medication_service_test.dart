import 'package:flutter_test/flutter_test.dart';
import 'package:heloderma/core/services/medication_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('uses the configured backend by default', () async {
    late Uri requestedUri;
    final client = MockClient((request) async {
      requestedUri = request.url;
      return http.Response('["METFORMIN"]', 200);
    });
    addTearDown(client.close);
    final service = MedicationService(client: client);

    await service.search('met');

    expect(requestedUri.origin, 'https://77.216.224.127:5000');
  });

  test('requests suggestions for a single-letter prefix', () async {
    late Uri requestedUri;
    final client = MockClient((request) async {
      requestedUri = request.url;
      return http.Response('["M"]', 200);
    });
    addTearDown(client.close);
    final service = MedicationService(
      client: client,
      baseUrl: 'https://api.example.test',
    );

    expect(await service.search('m'), ['M']);
    expect(requestedUri.queryParameters['prefix'], 'm');
  });

  test('requests the backend medication suggestion endpoint', () async {
    late Uri requestedUri;
    final client = MockClient((request) async {
      requestedUri = request.url;
      return http.Response('["METFORMIN", "METOPROLOL"]', 200);
    });
    addTearDown(client.close);
    final service = MedicationService(
      client: client,
      baseUrl: 'https://api.example.test',
    );

    final suggestions = await service.search(' met ', limit: 3);

    expect(requestedUri.path, '/medication-suggestions/get');
    expect(requestedUri.queryParameters, {
      'prefix': 'met',
      'k': '3',
      'language': 'any',
    });
    expect(suggestions, ['METFORMIN', 'METOPROLOL']);
  });

  test('reports an invalid backend response instead of hiding it', () async {
    final client = MockClient(
      (_) async => http.Response('{"name":"Med"}', 200),
    );
    addTearDown(client.close);
    final service = MedicationService(
      client: client,
      baseUrl: 'https://api.example.test',
    );

    await expectLater(service.search('med'), throwsA(isA<FormatException>()));
  });
}
