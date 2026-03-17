class Task {
  String title;

  Task({required this.title});

  Map<String, dynamic> toJson() {
    return {"title": title};
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(title: json['title']);
  }
}
