import '../../domain/entities/note.dart';
import '../models/note_local_model.dart';
import '../models/note_remote_model.dart';

class NoteAdapter {
  static Note fromRemote(NoteRemoteModel model) {
    if (model.id is! int) {
      throw FormatException('Invalid id: ${model.id}');
    }

    if (model.title is! String || model.body is! String) {
      throw FormatException('Invalid title/body');
    }

    return Note(
      id: model.id as int,
      title: model.title as String,
      content: model.body as String,
    );
  }

  static Note fromLocal(NoteLocalModel model) {
    return Note(
      id: model.id,
      title: model.title,
      content: model.content,
    );
  }

  static NoteLocalModel toLocal(Note note) {
    return NoteLocalModel(
      id: note.id,
      title: note.title,
      content: note.content,
    );
  }
}