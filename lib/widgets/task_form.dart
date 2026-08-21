import 'package:flutter/material.dart';
import '../models/task.dart';

class MyCustomForm extends StatefulWidget {
  final Function(String, String, Priorities) onAddTask;
  const MyCustomForm({super.key, required this.onAddTask});

  @override
  MyCustomFormState createState() => MyCustomFormState();
}

class MyCustomFormState extends State<MyCustomForm> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  Priorities selectedPriority = Priorities.medium;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          SizedBox(height: 20),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 200),
            child: TextFormField(
              textAlign: TextAlign.center,
              controller: titleController, // DODAJ KONTROLER
              validator: (value) {
                if (value.toString().trim() == '') {
                  return 'Please enter some text';
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Enter your task title',
                border: OutlineInputBorder(),  // ← RAMKA
                contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              ),
            ),
          ),
          SizedBox(height: 20),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 200),
            child: TextFormField(
              textAlign: TextAlign.center,
              controller: descriptionController, // DODAJ KONTROLER
              validator: (value) {
                if (value.toString().trim() == '') {
                  return 'Please enter some text';
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Enter your task description',
                border: OutlineInputBorder(),  // ← RAMKA
                contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              ),
            ),
          ),
          SizedBox(height: 20),
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 200),
              child: DropdownButtonFormField<Priorities>(
                initialValue: Priorities.medium,
                alignment: Alignment.center,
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
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                widget.onAddTask(
                  titleController.text.trim(),
                  descriptionController.text.trim(),
                  selectedPriority
                );
                titleController.clear();
                descriptionController.clear();
              }
            },
            child: Text('Submit'),
          ),
        ],
      ),
    );
  }
}