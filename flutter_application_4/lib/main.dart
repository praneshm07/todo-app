import 'package:flutter/material.dart';
void main() {
  runApp(MaterialApp(
    home: TodoApp(),
  ));
}
class TodoApp extends StatefulWidget {
  @override
  State<TodoApp> createState() => _TodoAppState();
}
class _TodoAppState extends State<TodoApp> {
  TextEditingController task = TextEditingController();
  List<String> tasks = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo List"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          TextField(
            controller: task,
            decoration: InputDecoration(
              hintText: "Enter a task",
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (task.text.isNotEmpty) {
                  tasks.add(task.text);
                  task.clear();
                }
              });
            },
            child: Text("Add"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasks[index]),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        tasks.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}