import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:streaks/data/ideas_service.dart';

IdeasService serviceReplying(int status, String body) {
  final client = MockClient((request) async {
    return http.Response(
      body,
      status,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  });
  return IdeasService(client: client);
}

void main() {
  test('parses a list of ideas', () async {
    final service = serviceReplying(
      200,
      '[{"name": "Meditate", "emoji": "🧘"}]',
    );

    final ideas = await service.fetchIdeas();

    expect(ideas.single.name, 'Meditate');
    expect(ideas.single.emoji, '🧘');
  });

  test('throws IdeasException on a server error', () async {
    final service = serviceReplying(500, '{"error": "x"}');

    expect(service.fetchIdeas(), throwsA(isA<IdeasException>()));
  });

  test('throws FormatException when the body is not a list', () {
    final service = serviceReplying(200, '{"ideas": []}');

    expect(service.fetchIdeas(), throwsFormatException);
  });
}
