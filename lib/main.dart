import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/notes/data/datasources/notes_local_datasource_impl.dart';
import 'features/notes/data/datasources/notes_remote_datasource_impl.dart';
import 'features/notes/data/repositories/notes_repository_impl.dart';
import 'features/notes/data/strategy/fetch_strategy.dart';
import 'features/notes/domain/usecases/get_notes.dart';
import 'features/notes/presentation/pages/notes_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  final localDataSource = NotesLocalDataSourceImpl(prefs);
  final remoteDataSource = NotesRemoteDataSourceImpl();

  final repository = NotesRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
    // strategy: FetchStrategy.cacheFirst,
    strategy: FetchStrategy.remoteFirst,
  );

  final getNotes = GetNotes(repository);

  runApp(MyApp(getNotes: getNotes));
}

class MyApp extends StatelessWidget {
  final GetNotes getNotes;

  const MyApp({super.key, required this.getNotes});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NotesPage(getNotes: getNotes),
    );
  }
}