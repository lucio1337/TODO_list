import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_form.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();

  
}

class _MyHomePageState extends State<MyHomePage> {
  List<Task> tasks = [];
  final _editFormKey = GlobalKey<FormState>();

  void addTask(String title, String description, Priorities priority) {
    setState(() {
      tasks.add(Task(
        title: title,
        description: description,
        priority: priority
      ));
    });
  }
  void editTask(BuildContext context, int index) {
    Task task = tasks[index];
    TextEditingController titleController = TextEditingController(text: task.title);
    TextEditingController descriptionController = TextEditingController(text: task.description);
    Priorities priorityController = task.priority;
    Priorities selectedPriority = task.priority;

    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text('Edit Task'),
      content:
      Form(
        key: _editFormKey,
        child :Column(children: [
          SizedBox(height: 20),
          TextFormField(autocorrect: false,
          validator: (value) {
            if (value.toString().trim() == '') {
              return 'Please enter some text';
            }
            return null;
          },
           controller: titleController),
           SizedBox(height: 20),
          TextFormField(autocorrect: false, controller: descriptionController, validator: (value) {
            if (value.toString().trim() == '') {
              return 'Please enter some text';
            }
            return null;
          }),
          SizedBox(height: 20),
          DropdownButtonFormField<Priorities>(
            initialValue: selectedPriority,
            items: [
              DropdownMenuItem(value: Priorities.low, child: Text('Low', style: TextStyle(color: Colors.green))),
              DropdownMenuItem(value: Priorities.medium, child: Text('Medium', style: TextStyle(color: Colors.orange))),
              DropdownMenuItem(value: Priorities.high, child: Text('High', style: TextStyle(color: Colors.red))),
            ],
            onChanged: (value) {
              setState(() {
                priorityController = value!;
              });
            },
          )
        ],),
      ),
      actions: [
        TextButton(
          onPressed: () {
            if (_editFormKey.currentState!.validate()) {
            setState(() {
              task.title = titleController.text.trim();
              task.description = descriptionController.text.trim();
              task.priority = priorityController;
            });
            Navigator.pop(context);
            }
          },
          child: Text('Save'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Cancel'),
        ),
      ],
    ));
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            MyCustomForm(onAddTask: addTask), // PRZEKAZ FUNKCJĘ
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  Task task = tasks[index];
                  Priorities color = task.priority;
                  return ListTile(
                    onTap: () => editTask(context, index),
                    title: Text(
                      task.title,

                      style: TextStyle(
                        decoration: task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
                        color: task.isDone ? Colors.grey : (color == Priorities.low ? Colors.green : (color == Priorities.medium ? Colors.orange : Colors.red))
                      ),
                    ),
                    subtitle: Text(task.description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: task.isDone,
                          onChanged: (value) {
                            setState(() {
                              task.isDone = value!;
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              tasks.removeAt(index);
                            });
                          },
                        )
                      ],
                    )
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}