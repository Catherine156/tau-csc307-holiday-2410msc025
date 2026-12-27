class Note {
  Note({
    required this.title,
    required this.body,
    required this.time,
    this.isPinned = false,
    this.isDone = false,
  });

  String title;
  String body;
  DateTime time;
  bool isPinned;
  bool isDone;

  Map<String, dynamic> toJson() => {
    'title': title,
    'body': body,
    'time': time.toIso8601String(),
    'isPinned': isPinned,
    'isDone': isDone,
  };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
    title: json['title'],
    body: json['body'],
    time: DateTime.parse(json['time']),
    isPinned: json['isPinned'],
    isDone: json['isDone'],
  );
}
