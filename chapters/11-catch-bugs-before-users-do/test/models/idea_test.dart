import 'package:flutter_test/flutter_test.dart';
import 'package:streaks/models/idea.dart';

void main() {
  test('fromJson reads name and emoji', () {
    final idea = Idea.fromJson({'name': 'Walk', 'emoji': '🚶'});

    expect(idea.name, 'Walk');
    expect(idea.emoji, '🚶');
  });

  test('fromJson rejects a missing field', () {
    expect(
      () => Idea.fromJson({'name': 'Walk'}),
      throwsFormatException,
    );
  });
}
