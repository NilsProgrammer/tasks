class Task {
  String title;
  String description;
  String color;
  DateTime timestamp;
  DateTime? repeatsAfter;

  Task({
    this.title = "Title",
    this.description = "Description",
    this.color = "0xFFFFCAE9",
    required this.timestamp,
    this.repeatsAfter
  });
}