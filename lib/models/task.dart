enum Priorities { low, medium, high }

class Task{
  String title;
  String description;
  bool isDone;
  Priorities priority;
  Task({required this.title, required this.description, this.isDone = false, required this.priority});

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'isDone': isDone,
      'priority': priority.index,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      description: json['description'],
      isDone: json['isDone'],
      priority: Priorities.values[json['priority']],
    );
  }

}