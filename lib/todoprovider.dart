import 'package:flutter/foundation.dart';
import 'package:to_do_list/todomodel.dart';
import 'package:to_do_list/todoservice.dart';

class ToDoProvider extends ChangeNotifier {
  TodoModel? datamodel;

  Future<void> getAll() async {
    datamodel = await ToDoService.getData();
    notifyListeners();
  }

  Future<void> addItem(String newTask) async {
    await ToDoService.addItem(newTask: newTask);

    await getAll();
  }

  Future<void> deleteItem(int id) async {
    await ToDoService.deleteItem(id: id);

    await getAll();
  }

  Future<void> updateItem({required String title, required int id}) async {
    await ToDoService.updateItem(title: title, id: id);

    await getAll();
  }
}
