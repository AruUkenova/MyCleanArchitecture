class NoteRemoteModel {
  final dynamic id;
  final dynamic title;
  final dynamic body;

  NoteRemoteModel({
    required this.id,
    required this.title,
    required this.body,
  });

  factory NoteRemoteModel.fromJson(Map<String, dynamic> json) {
    return NoteRemoteModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}