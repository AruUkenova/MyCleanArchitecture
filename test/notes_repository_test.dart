import 'package:flutter_test/flutter_test.dart';

import 'package:aru38/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:aru38/features/notes/data/datasources/notes_remote_datasource.dart';
import 'package:aru38/features/notes/data/models/note_local_model.dart';
import 'package:aru38/features/notes/data/models/note_remote_model.dart';
import 'package:aru38/features/notes/data/repositories/notes_repository_impl.dart';
import 'package:aru38/features/notes/data/strategy/fetch_strategy.dart';

class FakeRemoteDataSource implements NotesRemoteDataSource {
  final List<NoteRemoteModel> notes;

  FakeRemoteDataSource(this.notes);

  @override
  Future<List<NoteRemoteModel>> getNotes() async => notes;
}

class FakeLocalDataSource implements NotesLocalDataSource {
  List<NoteLocalModel> cache;

  FakeLocalDataSource(this.cache);

  @override
  Future<void> cacheNotes(List<NoteLocalModel> notes) async {
    cache = notes;
  }

  @override
  Future<List<NoteLocalModel>> getCachedNotes() async => cache;
}

void main() {
  test('returns empty list when local and remote are empty', () async {
    final repository = NotesRepositoryImpl(
      remoteDataSource: FakeRemoteDataSource([]),
      localDataSource: FakeLocalDataSource([]),
      strategy: FetchStrategy.cacheFirst,
    );

    final result = await repository.getNotes();

    expect(result, isEmpty);
  });

  test('returns cached data first', () async {
    final repository = NotesRepositoryImpl(
      remoteDataSource: FakeRemoteDataSource([
        NoteRemoteModel(id: 2, title: 'Server', body: 'Remote body'),
      ]),
      localDataSource: FakeLocalDataSource([
        NoteLocalModel(id: 1, title: 'Local', content: 'Cached body'),
      ]),
      strategy: FetchStrategy.cacheFirst,
    );

    final result = await repository.getNotes();

    expect(result.first.title, 'Local');
  });
}