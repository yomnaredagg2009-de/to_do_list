import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/todoprovider.dart';

class UpdatePage extends StatelessWidget {
  final int id;
  final String oldtitle;

  UpdatePage({super.key, required this.id, required this.oldtitle});

  @override
  Widget build(BuildContext context) {
    String newTitle = oldtitle;

    final taskObject = context.read<ToDoProvider>();

    return Container(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Update Task",
            style: TextStyle(
              fontSize: 30,
              color: Colors.teal[400],
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: TextEditingController(text: oldtitle),
            onChanged: (value) {
              newTitle = value;
            },
          ),

          const SizedBox(height: 20),

          TextButton(
            onPressed: () {
              if (newTitle.trim().isNotEmpty) {
                taskObject.updateItem(id: id, title: newTitle);
              }

              Navigator.pop(context);
            },
            style: TextButton.styleFrom(backgroundColor: Colors.teal),
            child: const Text("Update", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
