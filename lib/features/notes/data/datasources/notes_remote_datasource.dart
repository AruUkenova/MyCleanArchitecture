import '../models/note_remote_model.dart';

abstract class NotesRemoteDataSource {
  Future<List<NoteRemoteModel>> getNotes();
}