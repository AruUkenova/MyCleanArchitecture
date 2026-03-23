import 'dart:async';

import '../models/note_remote_model.dart';
import 'notes_remote_datasource.dart';

class NotesRemoteDataSourceImpl implements NotesRemoteDataSource {
  @override
  Future<List<NoteRemoteModel>> getNotes() async {
       print('Requesting notes from remote...');
  await Future.delayed(const Duration(seconds: 1));

  // final response = [
  //   {'id': 1, 'title': 'First note', 'body': 'Hello from server'},
  //   {'id': 2, 'title': 'Second note', 'body': 'Another server note'},
  // ];
    //  final response = [];
     final response = [
  {'id': 'wrong', 'title': 'Bad note', 'body': 'Broken data'},
];

  print('Remote response: $response');

  return response.map((json) => NoteRemoteModel.fromJson(json)).toList();
}
}