import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/error/exceptions.dart';
import '../models/note_local_model.dart';
import 'notes_local_datasource.dart';

class NotesLocalDataSourceImpl implements NotesLocalDataSource {
  static const String cacheKey = 'CACHED_NOTES';

  final SharedPreferences sharedPreferences;

  NotesLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<void> cacheNotes(List<NoteLocalModel> notes) async {
    final jsonList = notes.map((e) => e.toJson()).toList();
    final jsonString = jsonEncode(jsonList);

    final success = await sharedPreferences.setString(cacheKey, jsonString);

    if (!success) {
      throw CacheException('Failed to cache notes');
    }
  }

  @override
Future<List<NoteLocalModel>> getCachedNotes() async {
  final jsonString = sharedPreferences.getString(cacheKey);
  print('Cache raw data: $jsonString');

  if (jsonString == null) {
    return [];
  }

  final List decoded = jsonDecode(jsonString);
  return decoded
      .map((e) => NoteLocalModel.fromJson(e as Map<String, dynamic>))
      .toList();
}
}