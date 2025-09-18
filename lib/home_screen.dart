import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sticky_notes/add_task.dart';
import 'package:sticky_notes/completedtask.dart';
import 'package:sticky_notes/modifyscreen.dart';

class Task {
  String title;
  bool isChecked;

  Task({required this.title, this.isChecked = false});

  Map<String, dynamic> toJson() => {'title': title, 'isChecked': isChecked};

  factory Task.fromJson(Map<String, dynamic> json) =>
      Task(title: json['title'], isChecked: json['isChecked']);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color color = const Color.fromARGB(157, 255, 255, 255);
  List<String> completedTaskList = [];
  final List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> tasksAsString = _tasks
        .map((task) => jsonEncode(task.toJson()))
        .toList();
    await prefs.setStringList('tasks', tasksAsString);
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? tasksAsString = prefs.getStringList('tasks');
    if (tasksAsString != null) {
      setState(() {
        _tasks.clear();
        _tasks.addAll(
          tasksAsString.map(
            (taskString) => Task.fromJson(jsonDecode(taskString)),
          ),
        );
        completedTaskList = _tasks
            .where((task) => task.isChecked)
            .map((task) => task.title)
            .toList();
      });
    }
  }

  void _navigateToAddTaskScreen() async {
    final String? newTaskTitle = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddTask()),
    );

    if (newTaskTitle != null && newTaskTitle.isNotEmpty) {
      setState(() {
        _tasks.add(Task(title: newTaskTitle));
        _sortTasks();
        _saveTasks();
      });
    }
  }

  void _sortTasks() {
    _tasks.sort((a, b) {
      if (a.isChecked && !b.isChecked) return 1;
      if (!a.isChecked && b.isChecked) return -1;
      return 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: const Color(0xFF0D7DDA),
        title: const Text(
          "To-Do List",
          style: TextStyle(color: Colors.white, fontSize: 32),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 180,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: FloatingActionButton(
                  backgroundColor: const Color(0xFF0D7DDA),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            Completed_Task(taskcompletelist: completedTaskList),
                      ),
                    );
                  },
                  child: const Text(
                    "Completed Task",
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                ),
              ),
            ),
            FloatingActionButton(
              backgroundColor: const Color(0xFF0D7DDA),
              onPressed: _navigateToAddTaskScreen,
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
      body: Column(
        children: [
          const SizedBox(
            height: 150,
            width: double.infinity,
            child: Center(
              child: Text(
                "To-Do List",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          const Divider(
            indent: 20,
            endIndent: 20,
            thickness: 3,
            color: Colors.black,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return InkWell(
                  onLongPress: () async {
                    final oldTitle = task.title;
                    final dynamic result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ModifyTask(modifytask: task.title),
                      ),
                    );

                    if (result == null) return;

                    if (result == "__DELETE__") {
                      setState(() {
                        _tasks.remove(task);
                        completedTaskList.remove(task.title);
                        _saveTasks();
                      });
                    } else {
                      setState(() {
                        if (completedTaskList.contains(oldTitle)) {
                          int completedIndex = completedTaskList.indexOf(
                            oldTitle,
                          );
                          completedTaskList[completedIndex] = result;
                        }
                        task.title = result;
                        _saveTasks();
                      });
                    }
                  },
                  child: Card(
                    color: color,
                    child: CheckboxListTile(
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 18,
                          decoration: task.isChecked
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      value: task.isChecked,
                      onChanged: (bool? newValue) {
                        setState(() {
                          task.isChecked = newValue!;
                          if (task.isChecked) {
                            completedTaskList.add(task.title);
                          } else {
                            completedTaskList.remove(task.title);
                          }
                          _sortTasks();
                          _saveTasks();
                        });
                      },
                    ),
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
