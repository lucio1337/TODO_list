enum Priorities { low, medium, high }

class Task{
  String title;
  String description;
  bool isDone;
  Priorities priority;
  Task({required this.title, required this.description, this.isDone = false, required this.priority});
}