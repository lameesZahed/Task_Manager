class Task {
  String? id;
  String title;
  bool isDone;

  Task({this.id, required this.title, this.isDone = false});

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['_id']?.toString(),
      title: json['title'] ?? 'No Title',
      isDone: json['isDone'] ?? false,
    );
  }
}