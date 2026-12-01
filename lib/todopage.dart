import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/addpage.dart';
import 'package:to_do_list/customlist.dart';
import 'package:to_do_list/todoprovider.dart';
import 'package:to_do_list/updatepage.dart';

class TodoPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Container(
        padding: const EdgeInsets.only(
          top: 60,
          left: 20,
          right: 20,
          bottom: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.playlist_add_check, size: 40, color: Colors.white),
                Text(
                  'ToDoList',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Consumer<ToDoProvider>(
              builder: (context, obj, child) {
                final total = obj.datamodel?.todoList.length ?? 0;
                return Text(
                  "$total Tasks",
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                );
              },
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Container(
                height: 300,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Consumer<ToDoProvider>(
                  builder: (context, taskObject, child) {
                    final tasks = taskObject.datamodel?.todoList;

                    if (tasks == null) {
                      taskObject.getAll();
                      return const Center(child: CircularProgressIndicator());
                    } else {
                      return ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          return CustomlistTile(
                            title: tasks[index].title,
                            onDelete: () {
                              taskObject.deleteItem(tasks[index].id);
                            },
                            onEdit: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (_) {
                                  return UpdatePage(
                                    id: tasks[index].id,
                                    oldtitle: tasks[index].title,
                                  );
                                },
                              );
                            },
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show the modal bottom sheet for adding a new task
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return AddPage();
            },
          );
        },
        backgroundColor: Colors.red[400],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
