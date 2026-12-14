import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:streaks/data/ideas_service.dart';
import 'package:streaks/ui/ideas/ideas_state.dart';
import 'package:streaks/ui/ideas/ideas_view_model.dart';

IdeasViewModel viewModelReplying(int status, String body) {
  final client = MockClient(
    (request) async => http.Response(body, status),
  );
  return IdeasViewModel(service: IdeasService(client: client));
}

void main() {
  test('loads ideas', () async {
    final viewModel = viewModelReplying(
      200,
      '[{"name": "Walk", "emoji": "x"}]',
    );

    await viewModel.load();

    final state = viewModel.state as IdeasLoaded;
    expect(state.ideas.single.name, 'Walk');
  });

  test('a server error becomes IdeasFailed', () async {
    final viewModel = viewModelReplying(500, '');

    await viewModel.load();

    final state = viewModel.state as IdeasFailed;
    expect(state.message, 'Server error 500');
  });

  test('unexpected JSON becomes IdeasFailed', () async {
    final viewModel = viewModelReplying(200, '{"ideas": []}');

    await viewModel.load();

    final state = viewModel.state as IdeasFailed;
    expect(state.message, 'The server sent bad data');
  });
}
