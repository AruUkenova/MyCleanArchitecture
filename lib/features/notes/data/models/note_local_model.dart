class NoteLocalModel {
  final int id;
  final String title;
  final String content;

  NoteLocalModel({
    required this.id,
    required this.title,
    required this.content,
  });

  factory NoteLocalModel.fromJson(Map<String, dynamic> json) {
    return NoteLocalModel(
      id: json['id'] as int,
      title: json['title'] as String,
      content: json['content'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
    };
  }
}