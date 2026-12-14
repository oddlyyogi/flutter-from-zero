// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';

const ideas = [
  {'name': 'Meditate 5 minutes', 'emoji': '🧘'},
  {'name': 'Drink a glass of water', 'emoji': '💧'},
  {'name': 'Read 10 pages', 'emoji': '📚'},
  {'name': 'Walk after lunch', 'emoji': '🚶'},
  {'name': 'No phone in bed', 'emoji': '😴'},
  {'name': 'Practice Spanish', 'emoji': '🇪🇸'},
  {'name': 'Stretch for 10 minutes', 'emoji': '🤸'},
  {'name': 'Write 3 good things', 'emoji': '📝'},
];

Future<void> main(List<String> args) async {
  final defaultMode = args.isEmpty ? 'ok' : args.first;
  final server = await HttpServer.bind('127.0.0.1', 8936);
  print('Ideas server on http://127.0.0.1:8936 ($defaultMode)');

  await for (final request in server) {
    final mode = request.uri.queryParameters['mode'] ?? defaultMode;
    print('${request.method} ${request.uri} -> $mode');
    await handle(request, mode);
  }
}

Future<void> handle(HttpRequest request, String mode) async {
  final response = request.response;
  response.headers.set('Access-Control-Allow-Origin', '*');
  response.headers.contentType = ContentType.json;

  if (request.uri.path != '/ideas') {
    response.statusCode = HttpStatus.notFound;
    response.write(jsonEncode({'error': 'Not found'}));
  } else if (mode == 'error') {
    response.statusCode = HttpStatus.internalServerError;
    response.write(jsonEncode({'error': 'Something broke'}));
  } else {
    if (mode == 'slow') {
      await Future.delayed(const Duration(seconds: 3));
    } else if (mode == 'hang') {
      await Future.delayed(const Duration(seconds: 20));
    }
    response.write(jsonEncode(mode == 'empty' ? [] : ideas));
  }
  await response.close();
}
