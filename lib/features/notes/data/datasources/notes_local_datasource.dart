import '../models/note_local_model.dart';

abstract class NotesLocalDataSource {
  Future<List<NoteLocalModel>> getCachedNotes();
  Future<void> cacheNotes(List<NoteLocalModel> notes);
}