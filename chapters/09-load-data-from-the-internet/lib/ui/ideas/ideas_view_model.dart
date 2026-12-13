import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../data/ideas_service.dart';
import 'ideas_state.dart';

class IdeasViewModel extends ChangeNotifier {
  IdeasViewModel({required this._service});

  final IdeasService _service;

  IdeasState _state = const IdeasLoading();

  IdeasState get state => _state;

  Future<void> load() async {
    _state = const IdeasLoading();
    notifyListeners();
    try {
      final ideas = await _service.fetchIdeas();
      _state = IdeasLoaded(ideas);
    } on TimeoutException {
      _state = const IdeasFailed('The server took too long');
    } on http.ClientException {
      _state = const IdeasFailed("Can't reach the ideas server");
    } on IdeasException catch (e) {
      _state = IdeasFailed(e.message);
    } on FormatException {
      _state = const IdeasFailed('The server sent bad data');
    }
    notifyListeners();
  }
}
