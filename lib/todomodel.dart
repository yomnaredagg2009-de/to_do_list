class ToDo {
  final int id;
  final String title;
  final String description;
  final bool isCompleted;
  final String createdAt;
  //hy
  ToDo({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
  });
}

///////
class TodoModel {
  final bool status;
  final String message;
  final List<ToDo> todoList;

  TodoModel({
    required this.status,
    required this.message,
    required this.todoList,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    final tempResult = (json['todoList'] as List)
        .map<ToDo>(
          (item) => ToDo(
            id: item['id'],
            title: item['title'] ?? '',
            description: item['description'] ?? '',
            isCompleted: item['isCompleted'] ?? false,
            createdAt: item['createdAt'] ?? '',
          ),
        )
        .toList();

    return TodoModel(
      todoList: tempResult,
      message: json['message'] ?? '',
      status: json['status'] ?? false,
    );
  }
}
