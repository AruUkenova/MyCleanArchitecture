import '../../domain/entities/note.dart';
import '../../domain/repositories/notes_repository.dart';
import '../adapters/note_adapter.dart';
import '../datasources/notes_local_datasource.dart';
import '../datasources/notes_remote_datasource.dart';
import '../strategy/fetch_strategy.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesRemoteDataSource remoteDataSource;
  final NotesLocalDataSource localDataSource;
  final FetchStrategy strategy;

  NotesRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    this.strategy = FetchStrategy.cacheFirst,
  });

  @override
  Future<List<Note>> getNotes() async {
    switch (strategy) {
      case FetchStrategy.cacheFirst:
        return _getCacheFirst();
      case FetchStrategy.remoteFirst:
        return _getRemoteFirst();
    }
  }

  Future<List<Note>> _getCacheFirst() async {
  final localNotes = await localDataSource.getCachedNotes();
  print('LOCAL NOTES COUNT: ${localNotes.length}');

  if (localNotes.isNotEmpty) {
    print('Loaded from cache');
    _refreshInBackground();
    return localNotes.map(NoteAdapter.fromLocal).toList();
  }

  print('Cache is empty, loading from remote');
  final remoteNotes = await remoteDataSource.getNotes();
  final domainNotes = remoteNotes.map(NoteAdapter.fromRemote).toList();

  await localDataSource.cacheNotes(
    domainNotes.map(NoteAdapter.toLocal).toList(),
  );

  return domainNotes;
}

  Future<List<Note>> _getRemoteFirst() async {
    try {
      final remoteNotes = await remoteDataSource.getNotes();
      final domainNotes = remoteNotes.map(NoteAdapter.fromRemote).toList();

      await localDataSource.cacheNotes(
        domainNotes.map(NoteAdapter.toLocal).toList(),
      );

      return domainNotes;
    } catch (_) {
      final localNotes = await localDataSource.getCachedNotes();
      return localNotes.map(NoteAdapter.fromLocal).toList();
    }
  }

  Future<void> _refreshInBackground() async {
    try {
      final remoteNotes = await remoteDataSource.getNotes();
      final domainNotes = remoteNotes.map(NoteAdapter.fromRemote).toList();

      await localDataSource.cacheNotes(
        domainNotes.map(NoteAdapter.toLocal).toList(),
      );
    } catch (_) {
      // молча игнорируем, чтобы UI не падал
    }
  }
}