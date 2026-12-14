import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/idea.dart';

class IdeasService {
  IdeasService({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  static final _url = Uri.http('localhost:8936', '/ideas');

  Future<List<Idea>> fetchIdeas() async {
    final response = await _client
        .get(_url)
        .timeout(const Duration(seconds: 5));

    if (response.statusCode != 200) {
      throw IdeasException('Server error ${response.statusCode}');
    }
    return switch (jsonDecode(response.body)) {
      List<dynamic> list => [
        for (final item in list)
          Idea.fromJson(item as Map<String, dynamic>),
      ],
      _ => throw const FormatException('Expected a list'),
    };
  }
}

class IdeasException implements Exception {
  IdeasException(this.message);

  final String message;

  @override
  String toString() => message;
}
