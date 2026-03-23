import 'package:flutter_test/flutter_test.dart';

import 'package:aru38/features/notes/data/adapters/note_adapter.dart';
import 'package:aru38/features/notes/data/models/note_remote_model.dart';

void main() {
  group('NoteAdapter.fromRemote', () {
    test('maps valid data correctly', () {
      final model = NoteRemoteModel(
        id: 1,
        title: 'Test',
        body: 'Body',
      );

      final note = NoteAdapter.fromRemote(model);

      expect(note.id, 1);
      expect(note.title, 'Test');
      expect(note.content, 'Body');
    });

    test('handles invalid data', () {
      final model = NoteRemoteModel(
        id: 'wrong',
        title: 'Test',
        body: 'Body',
      );

      expect(
        () => NoteAdapter.fromRemote(model),
        throwsA(isA<FormatException>()),
      );
    });
  });
}