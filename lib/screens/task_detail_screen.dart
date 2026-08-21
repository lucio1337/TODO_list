import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskDetailScreen extends StatefulWidget {
  final Task task;
  final Function(Task) onSave;
  
  const TaskDetailScreen({super.key, required this.task, required this.onSave});

  @override
  TaskDetailScreenState createState() => TaskDetailScreenState();
}

class TaskDetailScreenState extends State<TaskDetailScreen> {


  @override
  void initState() {
    super.initState();
    titleController.text = widget.task.title;
    descriptionController.text = widget.task.description;
    selectedPriority = widget.task.priority;
    }

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  Priorities selectedPriority = Priorities.medium;
  final _editFormKeyy = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Form(
        key: _editFormKeyy,
        child :Column(
          children: [
          SizedBox(height: 20),
          TextFormField(controller: titleController, autocorrect: false,
          validator: (value) {
            if (value.toString().trim() == '') {
              return 'Please enter some text';
            }
            return null;
          },
           ),
           SizedBox(height: 20),
          TextFormField(controller: descriptionController, autocorrect: false, validator: (value) {
            if (value.toString().trim() == '') {
              return 'Please enter some text';
            }
            return null;
          }),
          SizedBox(height: 20),
          DropdownButtonFormField<Priorities>(
            initialValue: widget.task.priority,
            items: [
              DropdownMenuItem(value: Priorities.low, child: Text('Low', style: TextStyle(color: Colors.green))),
              DropdownMenuItem(value: Priorities.medium, child: Text('Medium', style: TextStyle(color: Colors.orange))),
              DropdownMenuItem(value: Priorities.high, child: Text('High', style: TextStyle(color: Colors.red))),
            ],
            onChanged: (value) {
              setState(() {
                selectedPriority = value!;
              });
            },
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_editFormKeyy.currentState!.validate()) {
                widget.task.title = titleController.text;
                widget.task.description = descriptionController.text;
                widget.task.priority = selectedPriority;
                widget.onSave(widget.task);
                Navigator.pop(context);
              }
            },
            child: Text('Submit'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel'),
          ),
        ],),
      )
            
          ]
        )
      )
    );
  }
}